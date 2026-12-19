// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get profiles => 'プロフィール';

  @override
  String get couldNotLoadProfiles => 'プロフィールを読み込めませんでした。';

  @override
  String get profilesOnThisDevice => 'この端末のプロフィール';

  @override
  String get active => '使用中';

  @override
  String get signInToOpen => 'サインインして開く';

  @override
  String get switchLabel => '切り替え';

  @override
  String deleteValue(Object value) {
    return '「$value」を削除しますか？';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get deleteProfile => 'プロフィールを削除';

  @override
  String get loadingProfiles => 'プロフィールを読み込み中';

  @override
  String deleteValue2(Object value) {
    return '$valueを削除';
  }

  @override
  String get appearance => '外観';

  @override
  String get system => 'システム';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get settings => '設定';

  @override
  String get tasks => 'タスク';

  @override
  String get movingATaskWithSubtasksTo => 'サブタスクのあるタスクをゴミ箱に移動するとき';

  @override
  String get keptSubtasksMoveUpOneLevel => '残したサブタスクは1階層上がります。';

  @override
  String get thisSettingCouldNotBeLoaded => 'この設定を読み込めませんでした。';

  @override
  String get askEveryTime => '毎回確認する';

  @override
  String get moveTheSubtasksToTheTrash => 'サブタスクもゴミ箱に移動する';

  @override
  String get keepTheSubtasks => 'サブタスクを残す';

  @override
  String get about => 'このアプリについて';

  @override
  String get openSourceLicenses => 'オープンソースライセンス';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'LifeFlowの構築に使われているソフトウェアのライセンスです。';

  @override
  String get calendar => 'カレンダー';

  @override
  String get theseSettingsCouldNotBeLoaded => 'これらの設定を読み込めませんでした。';

  @override
  String get weekStartsOn => '週の開始曜日';

  @override
  String get monday => '月曜日';

  @override
  String get sunday => '日曜日';

  @override
  String get newMonthlyRepeatsInAMonth => 'その日がない月の新しい毎月の繰り返し';

  @override
  String get forExampleThe31stInApril => '例: 4月の31日。既存の繰り返しは選択を維持します。';

  @override
  String get skipThatMonth => 'その月をスキップ';

  @override
  String get useTheLastDayOfThe => '月の最終日を使う';

  @override
  String get mostItemsInOneView => '1つのビューの最大項目数';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => '最長期間（日数）';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'リマインダー';

  @override
  String get theReminderStatusCouldNotBe => 'リマインダーの状態を読み取れませんでした。';

  @override
  String get thisDeviceDoesNotShowReminders => 'この端末ではリマインダーは表示されません。';

  @override
  String get notificationsAreOffForLifeflow => 'LifeFlowの通知はオフです';

  @override
  String get turnLifeflowOnInYourSystem =>
      'リマインダーを表示するには、システムの通知設定でLifeFlowをオンにしてください。';

  @override
  String get remindersWillNotShowUntilYou => '許可するまでリマインダーは表示されません。';

  @override
  String get allow => '許可';

  @override
  String get remindersAreOn => 'リマインダーはオンです';

  @override
  String get remindersMayArriveAFewMinutes => 'リマインダーが数分遅れることがあります';

  @override
  String get allowExactRemindersToGetThem => '正確なリマインダーを許可すると、時刻ちょうどに通知されます。';

  @override
  String get save => '保存';

  @override
  String fromMinToMax(Object min, Object max) {
    return '$min～$max';
  }

  @override
  String get account => 'アカウント';

  @override
  String get signOut => 'サインアウト';

  @override
  String get signIn => 'サインイン';

  @override
  String get signInIsNotConfiguredIn => 'このビルドではサインインが設定されていません。';

  @override
  String get signOut2 => 'サインアウトしますか？';

  @override
  String get moveYourDataToThisAccount => 'データをこのアカウントに移しますか？';

  @override
  String get newSpace => '新しいスペース';

  @override
  String get moveMyData => 'データを移す';

  @override
  String get orUseEmail => 'またはメールを使う';

  @override
  String get signingIn => 'サインイン中';

  @override
  String get email => 'メール';

  @override
  String get password => 'パスワード';

  @override
  String get yourData => 'データ';

  @override
  String get exportThisProfile => 'このプロフィールをエクスポート';

  @override
  String get restoreFromAFile => 'ファイルから復元';

  @override
  String get undoLastRestore => '直前の復元を取り消す';

  @override
  String get exportThisProfile2 => 'このプロフィールをエクスポートしますか？';

  @override
  String get exportLabel => 'エクスポート';

  @override
  String get thisFileDiffersFromThisProfile => 'このファイルはこのプロフィールと異なります';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'ファイルのみ: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'この端末のみ: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'すべて上書き';

  @override
  String get merge => '統合';

  @override
  String get useTheNewerVersion => '新しい方を使う';

  @override
  String get addWhatIsOnlyInThe => 'ファイルにのみあるものを追加';

  @override
  String get someSubtasksWouldNotFit => '一部のサブタスクは収まりません';

  @override
  String get keepThisDeviceSParents => 'この端末の親を維持';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'フォーカスセッションが実行中です';

  @override
  String get endItFirstOnlyOneSession => '先に終了してください。同時に実行できるセッションは1つだけです。';

  @override
  String get openIt => '開く';

  @override
  String get endTheSession => 'セッションを終了しますか？';

  @override
  String get keepGoing => '続ける';

  @override
  String get pomodoro => 'ポモドーロ';

  @override
  String get stopwatch => 'ストップウォッチ';

  @override
  String get countsUpUntilYouEndIt => '終了するまでカウントアップします。';

  @override
  String get start => '開始';

  @override
  String get focus => 'フォーカス';

  @override
  String get timeIsUp => '時間です';

  @override
  String get paused => '一時停止中';

  @override
  String focusedValue(Object value) {
    return 'フォーカス $value';
  }

  @override
  String get end => '終了';

  @override
  String get cancelTheSession => 'セッションをキャンセルしますか？';

  @override
  String get nothingIsRecorded => '何も記録されません。';

  @override
  String get keepIt => '残す';

  @override
  String get cancelIt => 'キャンセルする';

  @override
  String get cancelSession => 'セッションをキャンセル';

  @override
  String get yourStopwatchIsStillRunning => 'ストップウォッチが動いています';

  @override
  String get endNow => '今すぐ終了';

  @override
  String get resume => '再開';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'LifeFlowを閉じている間にポモドーロが終了しました';

  @override
  String get discard => '破棄';

  @override
  String get countUntilNow => '現在までを記録';

  @override
  String get countUntilItEnded => '終了時刻までを記録';

  @override
  String get aFocusSessionCouldNotBe => 'フォーカスセッションを復元できませんでした';

  @override
  String get minutes => '分';

  @override
  String get close => '閉じる';

  @override
  String get endFocus => 'フォーカスを終了';

  @override
  String get changeAClosedPeriod => '締め切った期間を変更しますか？';

  @override
  String get changeIt => '変更する';

  @override
  String habitPageTitle(Object taskTitle) {
    return '習慣と目標: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'このタスクを読み込めませんでした。';

  @override
  String get thisTaskNoLongerExists => 'このタスクは存在しません。';

  @override
  String get trackAsAHabit => '習慣として記録';

  @override
  String get eachPeriodIsSavedAsDone => '各期間は達成または未達成として保存されます（目標がある場合は達成値）。';

  @override
  String get habitsUsuallyRepeat => '習慣は通常繰り返します';

  @override
  String get withoutARepeatThisHabitHas => '繰り返しがない場合、この習慣の期間は1つです。';

  @override
  String get everyDay => '毎日';

  @override
  String get addATargetToMeasureProgress => '目標を追加すると進捗を測定できます。';

  @override
  String get iTickIt => '自分でチェックする';

  @override
  String get fromMeasurements => '測定値から';

  @override
  String get add => '追加';

  @override
  String get noRunningPeriod => '進行中の期間はありません';

  @override
  String get addAPastValue => '過去の値を追加';

  @override
  String get noEndedPeriodsYet => '終了した期間はまだありません。';

  @override
  String get noMeasurementsYet => '測定値はまだありません。';

  @override
  String get correct => '修正…';

  @override
  String get withdraw => '取り下げ';

  @override
  String get theDayItCountsFor => '対象の日';

  @override
  String get target => '目標';

  @override
  String get loading => '読み込み中';

  @override
  String get removeTarget => '目標を削除';

  @override
  String get currentStreak => '現在の連続記録';

  @override
  String get last30Days => '過去30日間';

  @override
  String get allTime => '全期間';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return '$value2の値$valueの操作';
  }

  @override
  String get correctTheValue => '値を修正';

  @override
  String get value2 => '値';

  @override
  String get noteOptional => 'メモ（任意）';

  @override
  String get typeLabel => '種類';

  @override
  String get unit => '単位';

  @override
  String get eachPeriodCountsThe => '各期間の集計方法:';

  @override
  String get goals => '目標';

  @override
  String get archived => 'アーカイブ済み';

  @override
  String get trash => 'ゴミ箱';

  @override
  String get couldNotLoadTheGoals => '目標を読み込めませんでした。';

  @override
  String get restore => '復元';

  @override
  String get edit => '編集…';

  @override
  String get markAsDone => '完了にする';

  @override
  String get markAsActive => '進行中にする';

  @override
  String get archive => 'アーカイブ';

  @override
  String get unarchive => 'アーカイブを解除';

  @override
  String get moveToTrash => 'ゴミ箱に移動';

  @override
  String get thisGoalIsInTheTrash => 'この目標はゴミ箱にあるか、存在しません。';

  @override
  String get archivedUnarchiveItToChangeIt => 'アーカイブ済みです。変更するにはアーカイブを解除してください。';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'マイルストーンがある場合、進捗はチェックしたマイルストーンで計算されます。';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'マイルストーンはありません。ない場合、進捗はリンクしたタスクと習慣から計算されます。';

  @override
  String dueValue(Object value) {
    return '期限 $value';
  }

  @override
  String get remove => '削除';

  @override
  String get addMilestone => 'マイルストーンを追加';

  @override
  String get nothingLinkedYet => 'リンクはまだありません。';

  @override
  String get linkATaskOrHabit => 'タスクまたは習慣をリンク';

  @override
  String get linkAnEvent => 'イベントをリンク';

  @override
  String goalsForTitle(Object title) {
    return '$titleの目標';
  }

  @override
  String get noGoalsYetAddOneIn => '目標はまだありません。「目標」タブで追加してください。';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => '目標';

  @override
  String get project => 'プロジェクト';

  @override
  String get newGoalOrProject => '新しい目標またはプロジェクト';

  @override
  String get loadingGoals => '目標を読み込み中';

  @override
  String progressValue(Object value) {
    return '進捗: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return '$titleの操作';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'マイルストーン$titleの操作';
  }

  @override
  String clearLabel(Object label) {
    return '$labelをクリア';
  }

  @override
  String get title => 'タイトル';

  @override
  String get descriptionOptional => '説明（任意）';

  @override
  String get targetDate => '目標日';

  @override
  String get due => '期限';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '「$title」をゴミ箱に移動しました。タスクとイベントは残ります。';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'イベントを保存しましたが、リマインダーは保存できませんでした: $value';
  }

  @override
  String get eventMovedToTheTrash => 'イベントをゴミ箱に移動しました。';

  @override
  String get allDayAllDayEventsNever => '終日。終日イベントは重複として扱われません。';

  @override
  String get noCalendar => 'カレンダーなし';

  @override
  String get undo => '元に戻す';

  @override
  String get locationOptional => '場所（任意）';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'スケジュール: $taskTitle';
  }

  @override
  String get removeSchedule => 'スケジュールを削除';

  @override
  String get calendars => 'カレンダー';

  @override
  String get couldNotLoadTheCalendars => 'カレンダーを読み込めませんでした。';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'カレンダーはまだありません。イベントはカレンダーなしでも作成できます。';

  @override
  String moveNameToTheTrash(Object name) {
    return '「$name」をゴミ箱に移動しますか？';
  }

  @override
  String get itsEventsStayWithoutACalendar => 'イベントはカレンダーなしで残ります。';

  @override
  String get newCalendar => '新しいカレンダー';

  @override
  String editName(Object name) {
    return '$nameを編集';
  }

  @override
  String get editCalendar => 'カレンダーを編集';

  @override
  String moveNameToTheTrash2(Object name) {
    return '$nameをゴミ箱に移動';
  }

  @override
  String get name => '名前';

  @override
  String get timeZone => 'タイムゾーン';

  @override
  String get repeat => '繰り返し';

  @override
  String get every => '間隔';

  @override
  String get withNoDayChosenItRepeats => '曜日を選ばない場合は、開始日と同じ曜日に繰り返します。';

  @override
  String get lastDate => '最終日';

  @override
  String get thisDevice => 'この端末';

  @override
  String get custom => 'カスタム…';

  @override
  String get atADateAndTime => '日時を指定…';

  @override
  String get addReminder => 'リマインダーを追加';

  @override
  String get setADateToBeReminded => '日付を設定すると、その前に通知できます。';

  @override
  String get remindBefore => '事前に通知';

  @override
  String labelTime(Object label) {
    return '$labelの時刻';
  }

  @override
  String removeLabelTime(Object label) {
    return '$labelの時刻を削除';
  }

  @override
  String removeLabel(Object label) {
    return '$labelを削除';
  }

  @override
  String get number => '数';

  @override
  String get times => '回数';

  @override
  String get search => '検索';

  @override
  String get remindAt => '通知日時';

  @override
  String get openNavigationMenu => 'ナビゲーションメニューを開く';

  @override
  String storageWarningMessage(Object message) {
    return 'ストレージの警告。$message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return '両方にあり内容が異なる: $differing（ファイルの方が新しい: $newerInFile）';
  }

  @override
  String get restoreOverwriteHint =>
      'このプロフィールはファイルの内容と完全に同じになります。この端末にしかない項目はゴミ箱に移動します。';

  @override
  String get restoreMergeHint => 'この端末のデータを残し、下で選んだものをファイルから取り込みます。';

  @override
  String get restoreNewerHint => '両方にある項目は、最後に変更された方を残します。';

  @override
  String get restoreUndoHint => '現在のデータは保持されるため、あとでこの復元を取り消せます。';

  @override
  String focusEndQuestion(Object duration) {
    return '$durationフォーカスしました。保存すると作業した時間が記録されますが、タスクは完了になりません。';
  }

  @override
  String get timeIsUpLower => '時間です';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'フォーカス: $what、$time。開く';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'フォーカス: $what、$time、一時停止中。開く';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · 一時停止中';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes分。どのように保存しますか？';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return '保存されていた状態のまま残し、何も記録していません（$reason）。新しいセッションを開始できます。';
  }

  @override
  String get eventRepeatHint =>
      'ここでの変更は、このイベントのすべての繰り返しに適用されます。1回だけ変更するには、カレンダーでその操作を使ってください。';

  @override
  String get closedPeriodContent =>
      'この期間は終了し、結果は保存されています。変更は当時の目標で判定され、変更内容は記録されます。';

  @override
  String goalUnlink(Object item) {
    return '$itemのリンクを解除';
  }

  @override
  String get goalUnlinkItem => '項目';

  @override
  String drawerProfileLabel(Object name) {
    return 'プロフィール: $name。プロフィールを開く';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'プロフィール: $name、$status。プロフィールを開く';
  }

  @override
  String get ovEmpty => 'タスクはまだありません。＋ボタンで最初のタスクを追加しましょう。';

  @override
  String get ovLoading => 'タスクを読み込み中';

  @override
  String get ovLoadError => 'タスクを読み込めませんでした。';

  @override
  String get ovNotInAList => 'リストなし';

  @override
  String get ovAddMenu => '追加';

  @override
  String get ovCloseAddMenu => '追加メニューを閉じる';

  @override
  String get ovAddTask => 'タスクを追加';

  @override
  String get ovNewList => '新しいリスト';

  @override
  String get ovNewEvent => '新しいイベント';

  @override
  String get ovNewTask => '新しいタスク';

  @override
  String get ovNewSubtask => '新しいサブタスク';

  @override
  String get ovRenameTask => 'タスク名を変更';

  @override
  String get ovRenameList => 'リスト名を変更';

  @override
  String get ovRename => '名前を変更';

  @override
  String get ovFocus => 'フォーカス…';

  @override
  String get ovSchedule => 'スケジュール…';

  @override
  String get ovHabitAndTarget => '習慣と目標…';

  @override
  String get ovGoals => '目標…';

  @override
  String get ovAddSubtask => 'サブタスクを追加';

  @override
  String get ovAddEvent => 'イベントを追加';

  @override
  String get ovColour => '色…';

  @override
  String get ovMoveUp => '上へ移動';

  @override
  String get ovMoveDown => '下へ移動';

  @override
  String get ovIndent => '上のタスクのサブタスクにする';

  @override
  String get ovOutdent => '1階層上げる';

  @override
  String get ovMoveToList => 'リストへ移動…';

  @override
  String get ovMoveToListTitle => 'リストへ移動';

  @override
  String get ovNoList => 'リストなし';

  @override
  String get ovColourTitle => '色';

  @override
  String get ovNoColour => '色なし';

  @override
  String get ovColorRed => '赤';

  @override
  String get ovColorOrange => 'オレンジ';

  @override
  String get ovColorAmber => 'アンバー';

  @override
  String get ovColorOlive => 'オリーブ';

  @override
  String get ovColorGreen => '緑';

  @override
  String get ovColorTeal => 'ティール';

  @override
  String get ovColorCyan => 'シアン';

  @override
  String get ovColorBlue => '青';

  @override
  String get ovColorIndigo => 'インディゴ';

  @override
  String get ovColorPurple => '紫';

  @override
  String get ovColorPink => 'ピンク';

  @override
  String get ovColorBrown => '茶';

  @override
  String ovComplete(Object title) {
    return '$titleを完了';
  }

  @override
  String ovMarkNotDone(Object title) {
    return '$titleを未完了にする';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return '測定値により完了: $title';
  }

  @override
  String ovExpand(Object title) {
    return '$titleを展開';
  }

  @override
  String ovCollapse(Object title) {
    return '$titleを折りたたむ';
  }

  @override
  String ovDragHandle(Object title) {
    return '$titleをドラッグして移動';
  }

  @override
  String ovListTrashed(Object title) {
    return '「$title」をタスクとイベントごとゴミ箱に移動しました。';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'イベント: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
      zero: '空',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'タイムライン';

  @override
  String get tlGoToToday => '今日へ移動';

  @override
  String get tlAllDay => '終日';

  @override
  String get tlNothingPlanned => '予定はまだありません。計画したタスクとイベントがここに表示されます。';

  @override
  String get tlNothingThisDay => '予定はありません。';

  @override
  String get tlShowMonth => '月カレンダーを表示';

  @override
  String get tlHideMonth => '月カレンダーを隠す';

  @override
  String get tlTruncated => '一部のみ表示しています';

  @override
  String get tlTruncatedHint => '項目数が「設定 → カレンダー」の上限を超えています。';

  @override
  String get tlLoading => 'タイムラインを読み込み中';

  @override
  String tlOverdue(int count) {
    return '期限切れ（$count）';
  }

  @override
  String get tlShowOverdue => '期限切れのタスクを表示';

  @override
  String get tlHideOverdue => '期限切れのタスクを隠す';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => '日';

  @override
  String get calWeek => '週';

  @override
  String get calMonth => '月';

  @override
  String get calYear => '年';

  @override
  String get calGoToToday => '今日へ移動';

  @override
  String get calPrevious => '前へ';

  @override
  String get calNext => '次へ';

  @override
  String get calZoomIn => '拡大';

  @override
  String get calZoomOut => '縮小';

  @override
  String get calShowNight => '夜間の時間帯を表示';

  @override
  String get calHideNight => '夜間の時間帯を隠す';

  @override
  String calNightFold(Object from, Object to) {
    return '$from～$toは非表示。表示する';
  }

  @override
  String get calOpenTimeline => 'タイムラインを開く';

  @override
  String get calMore => 'その他';

  @override
  String get moreOptions => 'その他のオプション';

  @override
  String get calManageCalendars => 'カレンダーを管理';

  @override
  String get calNewEvent => '新しいイベント';

  @override
  String get calNewTask => '新しいタスク';

  @override
  String get calScheduleTask => 'ここにタスクをスケジュール…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date $time';
  }

  @override
  String get calPickTask => 'どのタスクをスケジュールしますか？';

  @override
  String get calNoUnscheduled => '未完了のタスクはすべてスケジュール済みです。';

  @override
  String get calNow => '現在';

  @override
  String get calLoading => 'カレンダーを読み込み中';

  @override
  String get calLoadError => 'カレンダーを読み込めませんでした。';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
      zero: '予定なし',
    );
    return '$date、$_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => '夜間の時間帯';

  @override
  String get calNightHoursHint => '表示しない限り、日表示と週表示では隠されます。';

  @override
  String calNightFrom(Object time) {
    return '開始 $time';
  }

  @override
  String calNightTo(Object time) {
    return '終了 $time';
  }

  @override
  String get navOverview => '概要';

  @override
  String get navTimeline => 'タイムライン';

  @override
  String get navCalendar => 'カレンダー';

  @override
  String get navHabits => '習慣';

  @override
  String get navFocus => 'フォーカス';

  @override
  String get fsToday => '今日';

  @override
  String get fsLast7 => '過去 7 日間';

  @override
  String get fsAllTime => 'すべて';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回',
      zero: 'セッションなし',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => '過去 14 日間';

  @override
  String get fsByTask => 'タスク別';

  @override
  String get fsNoTask => 'タスクなしのフォーカス';

  @override
  String get fsGoneTask => '削除されたタスク';

  @override
  String fsLastDay(String date) {
    return '最終: $date';
  }

  @override
  String get fsEmpty => 'まだフォーカスは記録されていません。タイマーボタンで開始し、終了時に保存してください。';

  @override
  String get fsStart => 'フォーカスを開始';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours 時間 $minutes 分';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String get fsLessThanMinute => '1 分未満';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'このタスクのフォーカス';

  @override
  String get fsTaskNone => 'このタスクのフォーカスはまだ記録されていません。';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '1 回あたり平均 $time';
  }

  @override
  String get fsRecent => '最近のセッション';

  @override
  String continueWithProvider(String provider) {
    return '$providerで続行';
  }

  @override
  String get createAccount => 'アカウントを作成';

  @override
  String get createAccountButton => 'アカウントを作成';

  @override
  String get forgotPassword => 'パスワードをお忘れですか?';

  @override
  String get yourName => 'お名前';

  @override
  String get confirmPassword => 'パスワードの確認';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String passwordHint(int count) {
    return '$count 文字以上';
  }

  @override
  String passwordTooShort(int count) {
    return '$count 文字以上にしてください。';
  }

  @override
  String get passwordsDiffer => '2 つのパスワードが一致しません。';

  @override
  String get enterValidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get emailCodeTitle => 'コードを入力';

  @override
  String codeSentConfirm(String email) {
    return '新しいアカウントを確認するための 6 桁のコードを $email に送りました。このメールに既にアカウントがある場合、コードは届きません。サインインするか、パスワードをリセットしてください。';
  }

  @override
  String codeSentReset(String email) {
    return '$email にアカウントがあれば、新しいパスワードを設定するための 6 桁のコードが届きます。';
  }

  @override
  String get checkSpam => '届いていませんか? 迷惑メールフォルダを確認するか、新しいコードを送ってください。';

  @override
  String get emailCode => '6 桁のコード';

  @override
  String get enterSixDigits => 'メールに記載された 6 桁の数字を入力してください。';

  @override
  String get sendNewCode => '新しいコードを送る';

  @override
  String get newCodeSent => '新しいコードを送りました。';

  @override
  String get confirmAndSignIn => '確認してサインイン';

  @override
  String get resetPasswordTitle => 'パスワードのリセット';

  @override
  String get resetPasswordIntro =>
      'アカウントのメールアドレスを入力してください。新しいパスワードを設定するためのコードを送ります。';

  @override
  String get sendCode => 'コードを送る';

  @override
  String get savePasswordAndSignIn => '保存してサインイン';

  @override
  String get passwordChanged => 'パスワードを変更しました。サインインしています。';

  @override
  String get accountCreated => 'アカウントを作成しました。サインインしています。';

  @override
  String get authWrongCode => 'コードが間違っているか、期限切れです。新しいコードを送ってください。';

  @override
  String get authTooMany => '試行回数が多すぎます。数分後にもう一度お試しください。';

  @override
  String get authWeakPassword => 'このパスワードは弱すぎます。文字と数字を含む、より長いものにしてください。';

  @override
  String get authAccountExists =>
      'このメールのアカウントは既にあります。サインインするか、パスワードをリセットしてください。';

  @override
  String get authInvalidEmail => 'このメールアドレスは使用できません。';

  @override
  String get apCompleteButton => '項目の完了チェックボックス';

  @override
  String get apCompleteButtonHint =>
      '概要、タイムライン、カレンダー。オフ: 項目のオプションメニューから完了にします。';

  @override
  String get itMarkCompleted => '完了にする';

  @override
  String get itMarkNotCompleted => '未完了にする';

  @override
  String tpColourFromRoot(String title) {
    return '$title と同じ';
  }

  @override
  String get placeSection => '場所';

  @override
  String get placeNameHint => '例: A 棟';

  @override
  String get placeDetail => '詳細';

  @override
  String get placeDetailHint => '例: B 門、10 階、1016 号室';

  @override
  String get placePoint => '地図上の地点';

  @override
  String get placePointHint => '地図のリンクを貼り付けるか、21.0285, 105.8542 と入力';

  @override
  String placeFound(String point) {
    return '地図上の $point';
  }

  @override
  String get placeNotFound => 'このテキストに地図上の地点がありません。地図のリンクか 2 つの数値を貼り付けてください。';

  @override
  String get placeReadShortLink => 'この短縮リンクを読む';

  @override
  String get placeShortLinkFailed =>
      'この短縮リンクを読めませんでした。ブラウザーで開いて完全なアドレスをコピーしてください。';

  @override
  String get placeAdd => '場所を追加';

  @override
  String get placeEdit => '場所を変更';

  @override
  String get placeRemove => '削除';

  @override
  String get placeOpenMap => '地図で開く';

  @override
  String get linksSection => 'リンク';

  @override
  String get linkAdd => 'リンクを追加';

  @override
  String get linkEdit => 'リンクを変更';

  @override
  String get linkRemove => 'リンクを削除';

  @override
  String get linkUrl => 'Web アドレス';

  @override
  String get linkTitle => 'タイトル (任意)';

  @override
  String get linkInvalid => 'https://example.com のような Web アドレスを入力してください。';

  @override
  String get linkOpenFailed => '開けませんでした。';

  @override
  String get docLinkOne => 'ドキュメントをリンク';

  @override
  String docUnlinkFrom(String title) {
    return '$title へのリンクを削除';
  }

  @override
  String get clSection => 'チェックリスト';

  @override
  String clForDate(String date) {
    return '$date のチェックリスト';
  }

  @override
  String get clForThisTime => 'この回のチェックリスト';

  @override
  String get clAddHint => '項目を追加';

  @override
  String get clAdd => '追加';

  @override
  String get clEdit => '項目を変更';

  @override
  String clRemove(String text) {
    return '$text を削除';
  }

  @override
  String clTick(String text) {
    return '$text にチェック';
  }

  @override
  String clUntick(String text) {
    return '$text のチェックを外す';
  }

  @override
  String clProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get clPerTimeHint =>
      '回ごとにチェックします。タイムラインかカレンダーで回を開いてください。ここでの変更はすべての回に反映されます。';

  @override
  String get clOwnNote => 'この回には専用のリストがあります。';

  @override
  String get clFollowNote => 'タスクのリストを、この回の分としてチェックします。ここでの変更はこの回だけです。';

  @override
  String get clEmptyOwn => 'この回のリストは空です。';

  @override
  String get clCopyEarlier => '以前の回のリストをコピー…';

  @override
  String get clEarlierTitle => 'どのリストをコピーしますか？';

  @override
  String get clNoEarlier => '専用のリストがある回はまだありません。';

  @override
  String get clAnotherTime => '別の回';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'チェックリストの操作';

  @override
  String clTooMany(int max) {
    return 'チェックリストの項目は最大 $max 個です。';
  }

  @override
  String get filesSection => 'ファイル';

  @override
  String get filesAdd => 'ファイルまたは画像を追加';

  @override
  String get filesRemove => 'ファイルを外す';

  @override
  String filesAlready(String name) {
    return '$name はすでにあります。';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · 別の端末にあります';
  }

  @override
  String get filesElsewhereShort => '別の端末にあります';

  @override
  String get filesUnreadableShort => '読み取れません';

  @override
  String get filesOnThisDevice => 'ファイルは追加した端末に保存されます。他の端末には名前だけが表示されます。';

  @override
  String get tvScope => '変更の適用先';

  @override
  String get tvEveryTime => 'すべての回';

  @override
  String get tvThisRepeat => 'この繰り返し';

  @override
  String tvOnlyDate(String date) {
    return '$date のみ';
  }

  @override
  String get tvOnlyThisTime => 'この回のみ';

  @override
  String get tvFromTask => 'タスクと同じ';

  @override
  String get tvFromRepeat => 'この繰り返しのすべての回と同じ';

  @override
  String get tvSetHere => 'ここで変更';

  @override
  String get tvClear => 'この変更を取り消す';

  @override
  String get tvChooseSubtasks => 'サブタスクを選ぶ…';

  @override
  String get tvSubtasksTitle => 'これらの回のサブタスク';

  @override
  String get tvAllSubtasks => 'すべてのサブタスク';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return 'サブタスク $shown/$total';
  }

  @override
  String get clRepeatOwnNote => 'この繰り返しのすべての回はこのリストから始まります。';

  @override
  String get clRepeatFollowNote => 'タスクのリストです。ここでの変更はこの繰り返しのすべての回に反映されます。';

  @override
  String get clFollowRepeatNote =>
      'この繰り返しのリストを、この回の分としてチェックします。ここでの変更はこの回だけです。';

  @override
  String get lockTitle => 'サブタスクをロック';

  @override
  String get lockHint => '概要で位置が固定されます。ドラッグも移動もできません。';

  @override
  String get lockLock => 'サブタスクをロック';

  @override
  String get lockUnlock => 'サブタスクのロックを解除';

  @override
  String subtreeCount(int done, int total) {
    return 'サブタスク $done/$total';
  }

  @override
  String subtreeRemove(String title) {
    return '$title をこの回から外す';
  }

  @override
  String get timePageTitle => 'この回';

  @override
  String get timeOpenDetails => 'この回の詳細';

  @override
  String get timeOpenWholeTask => 'タスク全体を見る';

  @override
  String get timeOpenWholeEvent => '予定全体を見る';

  @override
  String get timeRenameThis => 'この回の名前を変更';

  @override
  String get timeChangePlaceThis => 'この回の場所を変更';

  @override
  String get timeUndoThis => 'この回の変更を取り消す';

  @override
  String timeRenamedFrom(String title) {
    return 'この回だけの名前です。予定の名前は $title';
  }

  @override
  String get timeOnce => '1回のみ';

  @override
  String get timeRepeats => '繰り返し';

  @override
  String get timeExtra => '別の回';

  @override
  String get timeMoved => '移動済み';

  @override
  String get timeCancelled => '中止';

  @override
  String get evNotesFromEvent => '予定と同じ';

  @override
  String get apWorkspace => '広いウィンドウのワークスペース';

  @override
  String get apWorkspaceHint =>
      'サイドバーとタブ：画面、タスク、回、予定、ドキュメントがタブで開きます。オフ：一度に1画面。';

  @override
  String get wsOpenToSide => '横に開く';

  @override
  String get wsMoveLeft => '左のペインへ移動';

  @override
  String get wsMoveRight => '右のペインへ移動';

  @override
  String get wsCloseOthers => '他のタブを閉じる';

  @override
  String get wsQuickOpenHint => 'タブ、画面、タスク、予定、ドキュメント、目標へ移動';

  @override
  String get wsQuickOpenNothing => '一致するものはありません';

  @override
  String get wsEventGone => 'この予定はもうありません。';

  @override
  String get stResults => '計測するタスク';

  @override
  String get stSyncAssistant => '同期とアシスタント';

  @override
  String get apCardStyle => 'カード';

  @override
  String get apCardStyleHint => '概要とタイムラインでタスク、予定、リストの色をどう表示するか。';

  @override
  String get apCardSideBar => 'サイドバー';

  @override
  String get apCardFilled => '塗りつぶし';

  @override
  String get calColours => '色';

  @override
  String get calColoursHint => 'カレンダーとタイムラインの土曜と日曜、タイムラインの日付見出し。';

  @override
  String get calSaturday => '土曜日';

  @override
  String get calSunday => '日曜日';

  @override
  String get calDayHeaders => 'タイムラインの日付見出し';

  @override
  String get calDayHeadersHint => 'テーマどおり。今日・土曜・日曜はそれぞれの色。';

  @override
  String get calColourNone => 'なし（テーマどおり）';

  @override
  String get cpHex => '16進コード';

  @override
  String get cpSample => '土 12 · 日 13';

  @override
  String get cpNone => '色なし';

  @override
  String get cpUse => '使う';

  @override
  String get cpShade => '濃淡：彩度と明るさ';

  @override
  String get cpHue => '色相';

  @override
  String get docNewMindmap => '新しいマインドマップ';

  @override
  String get docNewFlowchart => '新しいフローチャート';

  @override
  String get docNewSketch => '新しいスケッチ';

  @override
  String get docNewFlashcards => '新しい単語カード';

  @override
  String docComingSoon(String what) {
    return '$what：今後のバージョンで追加予定です。';
  }

  @override
  String get tlShowGrid => 'タイムグリッドで表示';

  @override
  String get tlShowList => 'リストで表示';

  @override
  String get tlSkipEmptyDays => '予定のない日を省く';

  @override
  String get tlShowEveryDay => 'すべての日を表示';

  @override
  String get stLinkPreview => 'リンクされた文書';

  @override
  String get stLinkPreviewHint => 'リンクをタップすると文書の冒頭を表示します。開くか、読み続けます';

  @override
  String get stLinkPreviewSheet => '下部に';

  @override
  String get stLinkPreviewPopup => 'ポップアップで';

  @override
  String get docToolToggle => '折りたたみ（トグル）';

  @override
  String get docToggleOpen => '中身を表示';

  @override
  String get docToggleClose => '中身を隠す';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと $count 行',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'タスク';

  @override
  String get addKindEvent => '予定';

  @override
  String get addNewSubtask => '新しいサブタスク';

  @override
  String get addWhen => '日時';

  @override
  String get addStart => '開始';

  @override
  String get addEnd => '終了';

  @override
  String get addDue => '期限';

  @override
  String get addRepeat => '繰り返し';

  @override
  String get addFullPage => 'ページ全体を開く';

  @override
  String get addTitleNeeded => 'タイトルを入力してください。';

  @override
  String get addStartNeeded => '開始日時を選んでください。';

  @override
  String addSavedNotAll(String why) {
    return '追加しましたが、一部は保存できませんでした: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'タイムグリッドで選ぶ';

  @override
  String get whenOnFields => '項目で選ぶ';

  @override
  String get gridSpansHint => '空いている時間をタップして追加します。最初がその時間、ほかは別の時間です。';

  @override
  String get gridZoneFirst => 'グリッドはこの端末の時計を使います。先にタイムゾーンをこの端末のものにしてください。';

  @override
  String spanRemove(String when) {
    return '$when を外す';
  }

  @override
  String get itemTimes => '予定の時間';

  @override
  String get itemTimesGrid => 'グリッド';

  @override
  String get itemTimesList => 'リスト';

  @override
  String get itemTimesNone => 'まだ予定はありません。';

  @override
  String get calPinDocument => 'ここにドキュメントをピン留め';

  @override
  String get calPickDocument => 'どのドキュメントをピン留めしますか？';

  @override
  String get calNoDocuments => 'まだドキュメントがありません。';

  @override
  String pinToRead(String time) {
    return '読む予定、$time';
  }

  @override
  String get pinRemove => 'ピン留めを外す';

  @override
  String get pinOpen => 'ドキュメントを開く';

  @override
  String get navArrange => 'メニューを並べ替え';

  @override
  String get navArrangeSetting => 'この端末での順番と表示する項目';

  @override
  String get navArrangeTitle => 'メニューを並べ替え';

  @override
  String get navArrangeHint => 'ハンドルをドラッグして順番を変更し、チェックを外すと非表示にします。この端末のみ。';

  @override
  String navArrangeDrag(String name) {
    return '$nameをドラッグ';
  }

  @override
  String get navArrangeAlways => '常に表示';

  @override
  String get navArrangeReset => '最初の状態に戻す';

  @override
  String get navArrangeDone => '完了';

  @override
  String get docNewFolder => '新しいフォルダ';

  @override
  String get docRenameFolder => 'フォルダ名を変更';

  @override
  String get docNotInFolder => 'フォルダなし';

  @override
  String get docMoveToFolder => 'フォルダに移動…';

  @override
  String get docPickFolder => 'どのフォルダに移動しますか？';

  @override
  String get docNoFolder => 'フォルダなし';

  @override
  String docFolderTrashed(String title) {
    return '「$title」をドキュメントごとゴミ箱に移動しました。';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のドキュメント',
      zero: '空',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'このフォルダにはまだドキュメントがありません。';

  @override
  String get mmUndo => '元に戻す';

  @override
  String get mmRedo => 'やり直す';

  @override
  String get mmAddChild => '子を追加';

  @override
  String get mmAddSibling => '兄弟を追加';

  @override
  String get mmEdit => 'テキストを編集';

  @override
  String get mmDelete => '削除';

  @override
  String get mmDeleteNodeOnly => 'ノードを削除し子は残す';

  @override
  String get mmDuplicate => 'ブランチを複製';

  @override
  String get mmPromote => '1 レベル上げる';

  @override
  String get mmDemote => '1 レベル下げる';

  @override
  String get mmMoveUp => '上へ移動';

  @override
  String get mmMoveDown => '下へ移動';

  @override
  String get mmCollapse => '折りたたむ';

  @override
  String get mmExpand => '展開';

  @override
  String get mmExpandAll => 'すべて展開';

  @override
  String get mmCollapseAll => 'すべて折りたたむ';

  @override
  String get mmFocusBranch => 'ブランチに集中';

  @override
  String get mmShowWholeMap => 'マップ全体を表示';

  @override
  String get mmFitToScreen => '画面に合わせる';

  @override
  String get mmCenterRoot => 'ルートを中央に';

  @override
  String get mmCenterSelected => '選択を中央に';

  @override
  String get mmZoomIn => '拡大';

  @override
  String get mmZoomOut => '縮小';

  @override
  String get mmLink => '別のノードにリンク';

  @override
  String get mmLinkHint => 'リンク先のノードをタップ';

  @override
  String get mmCancel => 'キャンセル';

  @override
  String get mmDone => '完了';

  @override
  String get mmSearch => '検索';

  @override
  String get mmSearchHint => 'テキストとメモを検索';

  @override
  String get mmNoResults => '結果なし';

  @override
  String get mmLayout => 'レイアウト';

  @override
  String get mmTheme => 'テーマ';

  @override
  String get mmExportTitle => '書き出し';

  @override
  String get mmImportTitle => '読み込み';

  @override
  String get mmProperties => 'プロパティ';

  @override
  String get mmOutline => 'アウトライン';

  @override
  String get mmText => 'テキスト';

  @override
  String get mmNotes => 'メモ';

  @override
  String get mmTags => 'タグ';

  @override
  String get mmAddTag => 'タグを追加';

  @override
  String get mmReferences => '項目へのリンク';

  @override
  String get mmAddReference => '項目をリンク';

  @override
  String get mmRelationships => 'ノード間のリンク';

  @override
  String get mmRelationshipLabel => 'ラベル';

  @override
  String get mmRemoveRelationship => 'リンクを削除';

  @override
  String get mmReverseRelationship => '向きを反転';

  @override
  String get mmBackground => '塗りつぶし';

  @override
  String get mmTextColor => '文字の色';

  @override
  String get mmShape => '形';

  @override
  String get mmBorder => '枠線';

  @override
  String get mmIcon => 'アイコン';

  @override
  String get mmBold => '太字';

  @override
  String get mmItalic => '斜体';

  @override
  String get mmAlignment => '配置';

  @override
  String get mmClear => 'クリア';

  @override
  String get mmNoSelection => 'ノードを選ぶとプロパティが表示されます';

  @override
  String get mmMore => 'その他';

  @override
  String get mmHiddenNodes => '非表示';

  @override
  String get mmMissingReference => '利用できません';

  @override
  String get mmMinimap => 'ミニマップ';

  @override
  String get mmLayoutLeftToRight => '左から右';

  @override
  String get mmLayoutRightToLeft => '右から左';

  @override
  String get mmLayoutTopToBottom => '上から下';

  @override
  String get mmLayoutBalanced => '両側';

  @override
  String get mmLayoutRadial => '放射状';

  @override
  String get mmShapeRounded => '角丸';

  @override
  String get mmShapeRectangle => '長方形';

  @override
  String get mmShapeEllipse => '楕円';

  @override
  String get mmShapePill => 'カプセル';

  @override
  String get mmShapeUnderline => '下線';

  @override
  String get mmShapeNone => '形なし';

  @override
  String get mmBorderSolid => '実線';

  @override
  String get mmBorderDashed => '破線';

  @override
  String get mmBorderDotted => '点線';

  @override
  String get mmBorderNone => 'なし';

  @override
  String get mmAlignStart => '先頭';

  @override
  String get mmAlignCenter => '中央';

  @override
  String get mmAlignEnd => '末尾';

  @override
  String get mmExportPng => '画像として書き出す (PNG)';

  @override
  String get mmExportPdf => 'PDF として書き出す';

  @override
  String get mmExportSvg => 'SVG として書き出す';

  @override
  String get mmExportOpml => 'アウトラインとして書き出す (OPML)';

  @override
  String get mmExportMarkdown => 'Markdown として書き出す';

  @override
  String get mmExportFailed => 'マインドマップを書き出せませんでした。';

  @override
  String get fcCanvasLabel => 'フローチャートのキャンバス';

  @override
  String get fcUndo => '元に戻す';

  @override
  String get fcRedo => 'やり直す';

  @override
  String get fcDelete => '削除';

  @override
  String get fcDuplicate => '複製';

  @override
  String get fcCopy => 'コピー';

  @override
  String get fcCut => '切り取り';

  @override
  String get fcPaste => '貼り付け';

  @override
  String get fcSelectAll => 'すべて選択';

  @override
  String get fcGroup => 'グループ化';

  @override
  String get fcUngroup => 'グループ解除';

  @override
  String get fcEditText => 'テキストを編集';

  @override
  String get fcZoomIn => '拡大';

  @override
  String get fcZoomOut => '縮小';

  @override
  String get fcFitToScreen => '画面に合わせる';

  @override
  String get fcActualSize => '実際のサイズ';

  @override
  String get fcCenterOnSelection => '選択範囲を中央に';

  @override
  String get fcSnapToGrid => 'グリッドに吸着';

  @override
  String get fcShowGrid => 'グリッドを表示';

  @override
  String get fcPanTool => '移動ツール';

  @override
  String get fcSelectTool => '選択ツール';

  @override
  String get fcAddStep => 'ここにステップを追加';

  @override
  String get fcPalette => '図形';

  @override
  String get fcProperties => 'プロパティ';

  @override
  String get fcText => 'テキスト';

  @override
  String get fcNote => 'メモ';

  @override
  String get fcType => '種類';

  @override
  String get fcShape => '形状';

  @override
  String get fcFillColor => '塗りつぶしの色';

  @override
  String get fcLabel => 'ラベル';

  @override
  String get fcCondition => '条件';

  @override
  String get fcRoute => 'コネクタ';

  @override
  String get fcDirection => '矢印';

  @override
  String get fcLineStyle => '線';

  @override
  String get fcTitle => 'タイトル';

  @override
  String get fcNothingSelected => '何も選択されていません';

  @override
  String get fcManySelected => '複数の項目を選択中';

  @override
  String get fcDefaultColor => '既定';

  @override
  String get fcTextColor => '文字の色';

  @override
  String get fcLineColor => '線の色';

  @override
  String get fcBold => '太字';

  @override
  String get fcItalic => '斜体';

  @override
  String get fcFontSize => '文字サイズ';

  @override
  String get fcTags => 'タグ（カンマ区切り）';

  @override
  String get fcIcon => 'アイコン';

  @override
  String get fcLineWidth => '線の太さ';

  @override
  String get fcResetRoute => '経路をリセット';

  @override
  String get fcWaypoints => '折れ点';

  @override
  String get fcLanes => 'スイムレーン';

  @override
  String get fcAddLane => 'レーンを追加';

  @override
  String get fcLaneSize => 'レーンの幅';

  @override
  String get fcMoveEarlier => '上へ移動';

  @override
  String get fcMoveLater => '下へ移動';

  @override
  String get fcDeleteLane => 'レーンを削除';

  @override
  String get fcLaneOrientation => 'レーンの向き';

  @override
  String get fcLaneRows => '行';

  @override
  String get fcLaneColumns => '列';

  @override
  String get fcProfile => 'チェック';

  @override
  String get fcProfileBasic => '基本';

  @override
  String get fcProfileProcess => 'プロセス';

  @override
  String get fcProfileStrict => '厳格';

  @override
  String get fcOpenSubprocess => 'サブプロセスを開く';

  @override
  String get fcCreateSubprocess => 'サブプロセスを作成';

  @override
  String get fcAutoLayout => '自動レイアウト';

  @override
  String get fcLayoutTb => '上から下';

  @override
  String get fcLayoutBt => '下から上';

  @override
  String get fcLayoutLr => '左から右';

  @override
  String get fcLayoutRl => '右から左';

  @override
  String get fcApply => '適用';

  @override
  String get fcCancel => 'キャンセル';

  @override
  String get fcSearch => '検索';

  @override
  String get fcAllTypes => 'すべての種類';

  @override
  String get fcNoMatches => '一致なし';

  @override
  String get fcPrevious => '前へ';

  @override
  String get fcNext => '次へ';

  @override
  String get fcSelectUpstream => '入ってくる経路を選択';

  @override
  String get fcSelectDownstream => '出ていく経路を選択';

  @override
  String get fcSelectConnected => '接続先を選択';

  @override
  String get fcEditLabel => 'ラベルを編集';

  @override
  String get fcDiagnostics => '図のチェック';

  @override
  String get fcNoProblems => '問題は見つかりませんでした。';

  @override
  String get fcMiniMap => '全体マップ';

  @override
  String get fcTypeStart => '開始';

  @override
  String get fcTypeEnd => '終了';

  @override
  String get fcTypeProcess => '処理';

  @override
  String get fcTypeDecision => '判断';

  @override
  String get fcTypeInput => '入力';

  @override
  String get fcTypeOutput => '出力';

  @override
  String get fcTypeDocument => '書類';

  @override
  String get fcTypeDatabase => 'データベース';

  @override
  String get fcTypeSubprocess => 'サブプロセス';

  @override
  String get fcTypeConnector => '結合子';

  @override
  String get fcTypeManualOperation => '手作業';

  @override
  String get fcTypeAnnotation => '注釈';

  @override
  String get fcExportPng => '画像として書き出す（PNG）';

  @override
  String get fcExportJson => 'フローチャートファイルとして書き出す（JSON）';

  @override
  String get fcExportFailed => 'フローチャートを書き出せませんでした。';

  @override
  String get skToolPen => 'ペン';

  @override
  String get skToolEraser => 'ストローク消しゴム';

  @override
  String get skToolSelect => '選択と変形';

  @override
  String get skToolPan => '移動';

  @override
  String get skToolShape => '図形';

  @override
  String get skToolText => 'テキスト';

  @override
  String get skToolSticky => '付箋';

  @override
  String get skToolFrame => 'フレーム';

  @override
  String get skToolConnector => 'コネクタ';

  @override
  String get skShapeRectangle => '長方形';

  @override
  String get skShapeRoundedRectangle => '角丸長方形';

  @override
  String get skShapeEllipse => '楕円';

  @override
  String get skShapeTriangle => '三角形';

  @override
  String get skShapePolygon => '多角形';

  @override
  String get skShapeLine => '線';

  @override
  String get skShapeArrow => '矢印';

  @override
  String get skShapeFreeform => 'フリーフォーム';

  @override
  String get skModeWhiteboard => 'ホワイトボードモード（スケッチに切り替え）';

  @override
  String get skModeSketch => 'スケッチモード（ホワイトボードに切り替え）';

  @override
  String skShapeTool(String kind) {
    return '図形：$kind';
  }

  @override
  String get skInsertImage => '画像を挿入';

  @override
  String get skFrames => 'フレーム';

  @override
  String get skFrameSelection => '選択範囲をフレームで囲む';

  @override
  String get skAddToFrame => '選択したフレームに追加';

  @override
  String get skRemoveFromFrame => 'フレームから外す';

  @override
  String get skDeleteFrameWithContents => 'フレームを内容ごと削除';

  @override
  String get skFillNone => '塗りなし';

  @override
  String get skFillLight => '薄い塗りつぶし';

  @override
  String get skFillSolid => '塗りつぶし';

  @override
  String skFillTooltip(String fill) {
    return '図形の塗り：$fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return '多角形の辺の数：$sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides辺';
  }

  @override
  String get skRoutingStraight => '直線';

  @override
  String get skRoutingOrthogonal => '直角';

  @override
  String skRoutingTooltip(String name) {
    return 'ルーティング：$name';
  }

  @override
  String get skHeadNone => 'なし';

  @override
  String get skHeadArrow => '矢印';

  @override
  String get skHeadTriangle => '三角';

  @override
  String skHeadStartTooltip(String head) {
    return '始点：$head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return '終点：$head';
  }

  @override
  String get skDashSolid => '実線';

  @override
  String get skDashDashed => '破線';

  @override
  String get skDashDotted => '点線';

  @override
  String skDashTooltip(String dash) {
    return '線：$dash';
  }

  @override
  String get skRemoveWaypoints => '経由点を削除';

  @override
  String skFontSizeTooltip(String size) {
    return 'フォントサイズ：$size';
  }

  @override
  String get skBold => '太字';

  @override
  String get skAlignStart => '先頭';

  @override
  String get skAlignCenter => '中央';

  @override
  String get skAlignEnd => '末尾';

  @override
  String skAlignTooltip(String align) {
    return '配置：$align';
  }

  @override
  String get skStickyColor => '付箋の色';

  @override
  String get skBrushPen => 'ペン';

  @override
  String get skBrushPencil => '鉛筆';

  @override
  String get skBrushBasic => '基本';

  @override
  String get skBrushHighlighter => '蛍光ペン';

  @override
  String skBrushTooltip(String type) {
    return 'ブラシ：$type';
  }

  @override
  String skColorSwatch(String hex) {
    return '色 #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return '色 #$hex、選択中';
  }

  @override
  String skBrushWidth(String width) {
    return '太さ $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return '不透明度 $percent %';
  }

  @override
  String get skUndo => '元に戻す';

  @override
  String get skRedo => 'やり直す';

  @override
  String get skDeleteSelection => '選択範囲を削除';

  @override
  String get skDuplicate => '複製';

  @override
  String get skArrange => '重ね順';

  @override
  String get skZToFront => '最前面へ';

  @override
  String get skZForward => '前面へ';

  @override
  String get skZBackward => '背面へ';

  @override
  String get skZToBack => '最背面へ';

  @override
  String get skAlignAndDistribute => '整列と等間隔配置';

  @override
  String get skAlignLeft => '左揃え';

  @override
  String get skAlignCenterX => '左右中央揃え';

  @override
  String get skAlignRight => '右揃え';

  @override
  String get skAlignTop => '上揃え';

  @override
  String get skAlignMiddle => '上下中央揃え';

  @override
  String get skAlignBottom => '下揃え';

  @override
  String get skDistributeH => '左右に等間隔で配置';

  @override
  String get skDistributeV => '上下に等間隔で配置';

  @override
  String get skFitToContent => '内容に合わせる';

  @override
  String get skZoom100 => '100 %に拡大縮小';

  @override
  String get skLayers => 'レイヤー';

  @override
  String get skAddLayer => 'レイヤーを追加';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個の要素',
      zero: '要素なし',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => '非表示';

  @override
  String get skShowLayer => '表示';

  @override
  String get skLockLayer => 'ロック';

  @override
  String get skUnlockLayer => 'ロック解除';

  @override
  String get skUntitled => '無題のスケッチ';

  @override
  String skLayerName(int number) {
    return 'レイヤー $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'フレーム $number';
  }

  @override
  String get skLossyTitle => '表示できない画像があります';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚の画像がありません',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚の画像が壊れています',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first、$second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts。そのまま保存されます（参照と壊れたデータは変更されません）。何も失われませんが、代わりの枠が表示され続けます。';
  }

  @override
  String get skLossyConfirm => 'そのまま保存';

  @override
  String get skActiveLayerMissing => '作業中のレイヤーはもうありません。';

  @override
  String skLayerLocked(String layer) {
    return 'レイヤー「$layer」はロックされています。ロックを解除するか、別のレイヤーを選んで描いてください。';
  }

  @override
  String skLayerHidden(String layer) {
    return 'レイヤー「$layer」は非表示です。表示するか、別のレイヤーを選んで描いてください。';
  }

  @override
  String get skSelectOneFrame => 'フレームを1つと、それに追加する要素を一緒に選択してください。';

  @override
  String get skElementLocked => 'この要素はロックされています。';

  @override
  String get skImageMissing => '画像が見つかりません。代わりの枠は残され、何も削除されていません。';

  @override
  String get skImageDamaged => '画像が壊れています。代わりの枠は残され、何も削除されていません。';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count個のコネクタの端が、存在しない、またはコネクタを受け付けないオブジェクトに接続されています。最後に分かっている位置に描画され、そのまま保持されます。',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のコネクタのスタイル値はこのバージョンでは未対応です。既定値を表示し、保存時には元の値を保持します。',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'この項目はもう存在しません。';

  @override
  String get skRejAlreadyExists => 'この ID の項目はすでに存在します。';

  @override
  String get skRejInsideGroup => 'この要素はグループ内にあります。先にグループを解除してください。';

  @override
  String get skRejNotTopLevel => 'グループ内にない要素にのみ使えます。';

  @override
  String get skRejConnectorsTopLevel => 'コネクタをグループに入れることはできません。';

  @override
  String get skRejCannotAttach => 'コネクタは図形、テキスト、付箋、画像にのみ接続できます。';

  @override
  String get skRejInvalidAnchor => 'この点にはコネクタを接続できません。';

  @override
  String get skRejNoGeometry => 'この要素には操作できる輪郭がありません。';

  @override
  String get skRejNotALine => '直線と矢印にのみ使えます。';

  @override
  String get skRejEndpointsCoincide => '両端を同じ位置に置くことはできません。';

  @override
  String get skRejNotFinite => 'この位置はキャンバスの外です。';

  @override
  String get skRejWouldFlip => '図形を0より小さくすることはできません。';

  @override
  String get skRejRotatedNonUniform => '回転した要素は縦横比を保ったままでのみサイズ変更できます。';

  @override
  String get skRejFrameNotRotatable => 'フレームは回転できません。';

  @override
  String get skRejNotAFrame => 'これにはフレームを選んでください。';

  @override
  String get skRejFrameInFrame => 'フレームを別のフレームの中に入れることはできません。';

  @override
  String get skRejAlreadyInFrame => 'この要素はすでにフレーム内にあります。';

  @override
  String get skRejNotInFrame => 'この要素はフレームに入っていません。';

  @override
  String get skRejFrameNeedsSize => 'ドラッグしてフレームのサイズを決めてください。';

  @override
  String get skRejNothingSelected => '先に何かを選択してください。';

  @override
  String get skRejNoExtent => '選択範囲にはサイズがありません。';

  @override
  String get skRejGroupNeedsTwo => 'グループ化するには2つ以上の要素を選択してください。';

  @override
  String get skRejDifferentLayers => '選択した要素が異なるレイヤーにあります。';

  @override
  String get skRejNotAGroup => 'これはグループではありません。';

  @override
  String get skRejNothingToDuplicate => '複製するものがありません。';

  @override
  String get skRejAlignNeedsTwo => '整列するには2つ以上の要素を選択してください。';

  @override
  String get skRejDistributeNeedsThree => '等間隔に配置するには3つ以上の要素を選択してください。';

  @override
  String get skRejLastLayer => '最後のレイヤーは削除できません。';

  @override
  String get skRejInvalid => 'この変更はできませんでした。';

  @override
  String skImportTooLarge(String size, String limit) {
    return '画像は$size MBで、上限は$limit MBです。';
  }

  @override
  String get skImportType => 'このファイルはPNG、JPEG、WebP、GIFのいずれの画像でもありません。';

  @override
  String get skImportHeader => '画像を読み込めませんでした。ファイルが壊れている可能性があります。';

  @override
  String skImportPixels(String width, String height, String limit) {
    return '画像は$width x $heightピクセルで、1辺の上限は$limitピクセルです。';
  }

  @override
  String get skPlaceholderMissing => '画像なし';

  @override
  String get skPlaceholderDamaged => '画像が破損';

  @override
  String get skPlaceholderUnreadable => '画像を読み込めません';

  @override
  String skImageNotExported(String id) {
    return '画像を描画できませんでした（$id）。代わりの枠を描画しました。';
  }

  @override
  String get skCanvasLabel => 'スケッチのキャンバス';

  @override
  String get skTextEditorLabel => 'テキスト';

  @override
  String get skThisDeviceOnly => 'この端末のみ';

  @override
  String get skNeedsUpdate =>
      'このスケッチは新しいバージョンのLifeFlowで保存されました。開くにはLifeFlowを更新してください。内容はそのまま保持されます。';

  @override
  String get skFileMissing => 'このスケッチのファイルはこの端末になく、読み込めません。';

  @override
  String get skReasonAutosave => '自動保存';

  @override
  String get skNotSavedBanner => '未保存: 一部の画像がありません。';

  @override
  String get skExportPng => 'PNGとして書き出す';

  @override
  String get skExportSkch => 'Sketchファイルとして書き出す';

  @override
  String get skExportSizeTitle => 'サイズを選択';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return '大きすぎます: 1辺 $side px または $limit MB のピクセルを超えています';
  }

  @override
  String get skExportEmpty => '書き出す内容がありません: スケッチが空です。';

  @override
  String get skExportFailed => '書き出せませんでした。';

  @override
  String get skExportBigTitle => '大きなファイル';

  @override
  String skExportBigBody(int mb) {
    return 'このファイルは約 $mb MB になります。メモリ上で作成するため時間がかかることがあります。続行しますか?';
  }

  @override
  String get skExportContinue => '書き出す';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return '大きすぎて書き出せません: 約 $mb MB、上限は $limit MB です。';
  }

  @override
  String get dataPreparingExport => '書き出しを準備しています…';

  @override
  String get dataReadingFile => 'ファイルを読み込んでいます…';

  @override
  String get dataRestoring => '復元しています…';

  @override
  String get dataExportBigTitle => '大きな書き出し';

  @override
  String dataExportBigBody(int mb) {
    return 'この書き出しは約 $mb MB です。まずこの端末に書き込み、選んだ場所にコピーします。続行しますか?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'この書き出しは約 $mb MB で、復元できる上限 $limit MB を超えます。保存はできますが、このバージョンでは復元できません。続行しますか?';
  }

  @override
  String get syReviewSketch =>
      '両方の端末でこの図が変更されました。新しい方を表示しています。もう一方は競合コピーとしてスケッチの履歴に残っています。';

  @override
  String get syFilesNoRoomTitle => 'サーバーに図を保存する空きがありません';

  @override
  String get syFilesNoRoomBody =>
      'サーバーのストレージがいっぱいです。スケッチはこの端末に残り、待機します。ほかはすべて同期されます。完全に削除したスケッチは30日後にサーバーから消えます。より大きなプランにすると空きが増えます。';

  @override
  String get syFilesUnreachableTitle => '図の送信を待っています';

  @override
  String get syFilesUnreachableBody =>
      'サーバーのファイル保存先に接続できませんでした。スケッチはこの端末に残り、次の同期で送られます。ほかはすべて同期されました。';

  @override
  String get syFilesFailedTitle => 'サーバーが図を受け付けませんでした';

  @override
  String get syFilesFailedBody =>
      'ファイル用の設定がまだかもしれません。スケッチはこの端末に残り、待機します。ほかはすべて同期されます。';

  @override
  String syFilesRoom(String used) {
    return 'サーバー上の図: $used';
  }

  @override
  String get syFilesRoomHint => '無料プランのファイル容量は合計1 GBです。';

  @override
  String get syFilesRoomNearlyFull =>
      'まもなくいっぱいです。無料プランのファイル容量は合計1 GBです。不要になったスケッチを削除して空きを作ってください。';

  @override
  String get navGoals => '目標';

  @override
  String get navSettings => '設定';

  @override
  String get navProfiles => 'プロフィール';

  @override
  String get habitsAdd => '習慣を追加';

  @override
  String get habitsNew => '新しい習慣';

  @override
  String get habitsLoadError => '習慣を読み込めませんでした。';

  @override
  String get habitsLoading => '習慣を読み込み中';

  @override
  String get habitsEmpty => '習慣はまだありません。＋で追加するか、タスクのメニューから「習慣と目標…」を選んでください。';

  @override
  String get habitsNoRepeat => '繰り返しなし';

  @override
  String habitsAddMeasurement(Object title) {
    return '$titleの測定値を追加';
  }

  @override
  String get resultsTitle => '自分でチェックする測定タスク';

  @override
  String get resultsHint => '各期間に保存する内容です。変更後に終了する期間に適用され、すでに保存された内容はそのままです。';

  @override
  String get resultsTarget => '目標で判定';

  @override
  String get resultsTargetHint => '達成、未達成、またはデータなし。';

  @override
  String get resultsTick => 'チェックを記録';

  @override
  String get resultsTickHint => 'チェックすると達成、しないと未達成になります。';

  @override
  String get resultsCouldNotLoad => 'この設定を読み込めませんでした。';

  @override
  String get calNewAllDayEvent => '新しい終日イベント';

  @override
  String get apDragHandles => 'ドラッグハンドル';

  @override
  String get apDragHandlesHint => '概要画面での設定です。オフの場合は、行を長押しして移動します。';

  @override
  String get apAuto => '自動';

  @override
  String get apAlways => '常に表示';

  @override
  String get apNever => '表示しない';

  @override
  String get apFont => 'フォント';

  @override
  String get apFontSystem => 'システム';

  @override
  String get apTextSize => '文字サイズ';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => '端末の文字サイズに上乗せされます。';

  @override
  String get tpTitle => 'タスク';

  @override
  String get tpGone => 'このタスクは存在しません。';

  @override
  String get tpFocus => 'フォーカス';

  @override
  String get tpTrash => 'ゴミ箱に移動';

  @override
  String get tpRename => '名前を変更';

  @override
  String tpUnder(Object title) {
    return '$titleのサブタスク';
  }

  @override
  String get tpList => 'リスト';

  @override
  String get tpColour => '色';

  @override
  String get tpNotes => 'メモ';

  @override
  String get tpNotesHint => 'メモを追加';

  @override
  String get tpSaveNotes => 'メモを保存';

  @override
  String get tpPlan => '計画';

  @override
  String get tpSchedule => 'スケジュールとリマインダー';

  @override
  String get tpNotScheduled => 'スケジュールなし';

  @override
  String get tpNotTracked => '記録しない';

  @override
  String get tpSubtasks => 'サブタスク';

  @override
  String get sySync => '同期';

  @override
  String get sySyncOff => 'オフ · データはこの端末にのみ保存されます';

  @override
  String get syUpToDate => '同期済み';

  @override
  String syUpToDateAt(Object time) {
    return '$timeに同期済み';
  }

  @override
  String get syNotSyncedYet => 'まだ同期されていません';

  @override
  String get sySyncing => '同期中…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '送信待ちの変更が$count件',
      one: '送信待ちの変更が1件',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'サーバーに接続できません · 再試行します';

  @override
  String get sySignedOut => 'サインアウト中 · 同期するにはサインインしてください';

  @override
  String get syUpdateNeeded => '同期を続けるにはLifeFlowを更新してください';

  @override
  String get syKeyChanged => '別の端末で再設定されました · 同期をオフにしてからオンにしてください';

  @override
  String get syWorkspaceGone => '同期されたコピーは削除されました';

  @override
  String get syNotYours => 'このアカウントではこのプロフィールを同期できません';

  @override
  String get syFailed => '同期に失敗しました · 再試行します';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '確認待ちの変更が$count件',
      one: '確認待ちの変更が1件',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'このプロフィールを同期';

  @override
  String get sySyncThisProfileHint =>
      'このアカウントでサインインしている端末間で、このプロフィールを同じ状態に保ちます。エンドツーエンドで暗号化されるため、サーバーはデータを読み取れません。';

  @override
  String get syNotAvailable => 'このビルドのLifeFlowでは同期を利用できません。';

  @override
  String get sySignInFirst => 'このプロフィールを同期するには、アカウントにサインインしてください。';

  @override
  String get syLockedProfile => 'サインアウトしました。このプロフィールを同期するには、もう一度サインインしてください。';

  @override
  String get syOpenProfiles => 'プロフィールを開く';

  @override
  String get sySyncNow => '今すぐ同期';

  @override
  String get syWhenToSync => '同期のタイミング';

  @override
  String get syAutomatic => '自動';

  @override
  String get syAutomaticHint => 'アプリを開いたとき、変更の数秒後、開いている間は数分ごと';

  @override
  String get syOnlySyncNow => '「今すぐ同期」をタップしたときのみ';

  @override
  String get syOnlySyncNowHint => 'タップするまで送受信しません';

  @override
  String get syUndoJoin => '参加を取り消す';

  @override
  String get syUndoJoinHint => 'この端末を参加前の状態に戻します。すでに送信した内容は他の端末に残ります。';

  @override
  String get syUndoJoinTitle => '参加を取り消しますか？';

  @override
  String get syUndoJoinBody =>
      'この端末は参加前のデータに戻り、同期がオフになります。すでに送信した内容は他の端末に残ります。';

  @override
  String get syUndo => '取り消す';

  @override
  String get syUndone => 'この端末を参加前の状態に戻しました。';

  @override
  String get syTurnOffTitle => '同期をオフにしますか？';

  @override
  String get syTurnOffBody =>
      'この端末ではこのプロフィールの同期を停止します。データはこの端末に残り、他の端末もコピーを保持します。';

  @override
  String get syTurnOff => 'オフにする';

  @override
  String get syTurnedOff => '同期をオフにしました。データはこの端末に残ります。';

  @override
  String get syDeleteServer => 'サーバーから自分のデータを削除';

  @override
  String get syDeleteServerHint => '同期されたコピーを削除します。この端末のデータは残ります。';

  @override
  String get syDeleteServerTitle => 'サーバーからデータを削除しますか？';

  @override
  String get syDeleteServerBody =>
      'サーバー上の暗号化されたコピーを削除し、同期をオフにします。この端末のデータは残ります。他の端末もデータを保持しますが、同期はできなくなります。';

  @override
  String get syDelete => '削除';

  @override
  String get syDeleted => 'サーバーからデータを削除しました。';

  @override
  String get syUpdateTitle => 'LifeFlowを更新';

  @override
  String get syUpdateBody =>
      '別の端末がより新しいLifeFlowを使っています。この端末は変更を送信できますが、更新するまで新しい変更を取り込めません。';

  @override
  String get syKeyChangedTitle => '同期が再設定されました';

  @override
  String get syKeyChangedBody =>
      '別の端末が新しい鍵で同期を再設定しました。ここで同期をオフにし、新しい復旧キーまたはパスフレーズでオンにしてください。';

  @override
  String get syWorkspaceGoneTitle => '同期されたコピーは削除されました';

  @override
  String get syWorkspaceGoneBody =>
      'このプロフィールの同期されたコピーがサーバーから削除されました。ここで同期をオフにしてください。もう一度オンにすると、新しい同期コピーが作られます。';

  @override
  String get syReviewsTitle => '確認する変更';

  @override
  String get syNoReviews => '確認する項目はありません。';

  @override
  String get syReviewChanged => '2台の端末で変更されました。新しい方の変更を残しました。';

  @override
  String get syReviewDeleted =>
      '1台で削除され、別の端末で編集されました。編集内容とともにゴミ箱にあります。元に戻すにはゴミ箱から復元してください。';

  @override
  String get syReviewUnreadable => 'このバージョンのLifeFlowでは読み取れない変更です。';

  @override
  String get syKeptValue => '残した方';

  @override
  String get syOtherValue => 'もう一方の変更';

  @override
  String get syEmptyValue => '（空）';

  @override
  String get syKeepThis => 'こちらを残す';

  @override
  String get syTakeOther => 'もう一方を採用';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'タスク',
        'event': 'イベント',
        'taskList': 'リスト',
        'calendar': 'カレンダー',
        'schedule': 'スケジュール',
        'reminder': 'リマインダー',
        'exception': '1回分の変更',
        'goal': '目標',
        'milestone': 'マイルストーン',
        'goalLink': '目標のリンク',
        'focusSession': 'フォーカスセッション',
        'periodResult': '習慣の結果',
        'workspaceSettings': '設定',
        'document': 'ドキュメント',
        'documentRevision': 'ドキュメントのバージョン',
        'documentLink': 'ドキュメントのリンク',
        'aiSession': 'アシスタントのセッション',
        'aiMessage': 'アシスタントのメッセージ',
        'aiProposal': 'アシスタントの提案',
        'sketch': 'スケッチ',
        'other': '項目',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => '同期をオンにする';

  @override
  String get syChecking => 'アカウントを確認中…';

  @override
  String get syTryAgain => '再試行';

  @override
  String get syProtectTitle => 'データをどのように保護しますか？';

  @override
  String get syProtectBody =>
      'データは送信前にこの端末で暗号化されます。別の端末で開くには、次のいずれかが必要です。紛失すると、同期されたコピーは開けなくなり、私たちにも開けません。';

  @override
  String get syUseRecoveryKey => '復旧キー（推奨）';

  @override
  String get syUseRecoveryKeyHint => '自動で作成される24語です。書き留めるか保存してください。';

  @override
  String get syUsePassphrase => 'パスフレーズ';

  @override
  String get syUsePassphraseHint => '自分で決める長いフレーズです。12文字以上にしてください。';

  @override
  String get syYourRecoveryKey => 'あなたの復旧キー';

  @override
  String get syRecoveryKeyBody =>
      'この24語を順番どおりに書き留めるか、ファイルに保存して、安全な場所に保管してください。別の端末を同期するときに必要です。';

  @override
  String get syRecoveryKeyQr => '復旧キーのQRコード';

  @override
  String get sySaveToFile => 'ファイルに保存';

  @override
  String get sySaved => '保存しました。';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow復旧キー。安全に保管してください。このキーとアカウントがあれば、誰でも同期データを読み取れます。';

  @override
  String get syNext => '次へ';

  @override
  String get syBack => '戻る';

  @override
  String get syConfirmKeyTitle => '復旧キーを確認';

  @override
  String syConfirmKeyBody(int first, int second) {
    return '復旧キーの$first番目と$second番目の語を入力してください。';
  }

  @override
  String syWordN(int n) {
    return '$n番目の語';
  }

  @override
  String get syTurnOn => '同期をオンにする';

  @override
  String get syChoosePassphrase => 'パスフレーズを選択';

  @override
  String get syPassphrase => 'パスフレーズ';

  @override
  String get syRepeatPassphrase => 'パスフレーズを再入力';

  @override
  String get syPassphraseHint => '12文字以上。関連のない言葉をいくつか組み合わせると、覚えやすく推測されにくくなります。';

  @override
  String get syPassphrasesDiffer => '2つのパスフレーズが一致しません。';

  @override
  String get syJoinTitle => '同期データに参加';

  @override
  String get syJoinBody => 'このアカウントはすでに別の端末から同期しています。そのデータのロックを解除します。';

  @override
  String get syRecoveryKey => '復旧キー';

  @override
  String get syRecoveryKeyHint => '24語をスペースで区切って入力';

  @override
  String get syJoinWhat => 'この端末にすでにあるデータはどうしますか？';

  @override
  String get syJoinMerge => '同期データに追加する（推奨）';

  @override
  String get syJoinMergeHint => 'この端末のデータとアカウントのデータの両方を残します。';

  @override
  String get syJoinReplace => '同期データのみを使う';

  @override
  String get syJoinReplaceHint => 'この端末のデータをまずファイルに保存してから置き換えます。取り消すこともできます。';

  @override
  String get syJoin => '参加';

  @override
  String get syTurnedOn => '同期をオンにしました。';

  @override
  String get syJoined => 'この端末はアカウントと同期するようになりました。';

  @override
  String get syExportSaved => 'この端末の以前のデータをファイルに保存しました。';

  @override
  String get syExportNotSaved => 'この端末の以前のデータはファイルに保存されませんでした。参加の取り消しは可能です。';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline': 'サーバーに接続できません。接続を確認して、もう一度お試しください。',
        'signedOut': 'サインアウトしています。プロフィールで再度サインインしてください。',
        'notYours': 'このアカウントではこのプロフィールを同期できません。',
        'recoveryKeyNotConfirmed': '語が一致しません。該当する位置の語を確認してください。',
        'recoveryKeyInvalid': '有効な復旧キーではありません。',
        'wrongRecoveryKey': 'この復旧キーではこのアカウントのデータを開けません。',
        'wrongPassphrase': 'このパスフレーズではこのアカウントのデータを開けません。',
        'passphraseTooShort': '12文字以上にしてください。',
        'passphraseTooCommon': 'このパスフレーズは一般的すぎます。別のものを選んでください。',
        'alreadyOn': '同期はすでにオンです。',
        'notOn': '同期はオフです。',
        'nothingToUndo': '取り消す操作はありません。',
        'reviewGone': 'すでに完了しているか、項目が存在しません。',
        'other': '問題が発生しました。もう一度お試しください。',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'スペース';

  @override
  String get spPersonal => '個人';

  @override
  String get spNewSpace => '新しいスペース…';

  @override
  String get spJoinSpace => 'コードで参加…';

  @override
  String spChooseSpace(String name) {
    return 'スペース: $name';
  }

  @override
  String get spUnnamed => '共有スペース';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'オーナー',
        'editor': '編集者',
        'viewer': '閲覧者',
        'other': 'メンバー',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n人',
      one: '1人',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => '閲覧のみ';

  @override
  String get spLeftCopy => '読み取り専用のコピーです。あなたはこのスペースから退出しています';

  @override
  String get spLeftExport => 'あなたはこのスペースから退出しています。コピーをエクスポートしてから削除してください。';

  @override
  String spBarLabel(String name, String details) {
    return '$name、$details。スペースの詳細';
  }

  @override
  String get spSpaceName => 'スペース名';

  @override
  String get spCreate => '作成';

  @override
  String get spCreated => 'スペースを作成しました。詳細から誰かを招待できます。';

  @override
  String get spJoinTitle => 'スペースに参加';

  @override
  String get spJoinHint => '受け取ったコードまたはlifeflow://join/のリンク';

  @override
  String get spJoinNameHint => 'スペースの他のメンバーに表示される名前';

  @override
  String get spJoinNameNeeded => '名前を入力してください。スペースの他のメンバーにはこの名前で表示されます。';

  @override
  String get spLook => '確認';

  @override
  String spInvitedAs(String role) {
    return '$roleとして招待されています。';
  }

  @override
  String get spJoinApproveNote => '申請後、オーナーが承認すると参加できます。それまでスペースの内容は表示されません。';

  @override
  String get spJoinAtOnceNote => '参加するとすぐに入れます。';

  @override
  String get spRulesTitle => 'スペースのルール';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': '退出または削除されると、スペースはあなたの端末から消えます。',
        'disappearWithExport':
            '退出または削除されると、先にコピーをエクスポートできます。その後、スペースはあなたの端末から消えます。',
        'keepReadOnly': '退出または削除されても、その時点の内容を読み取り専用のコピーとして保持できます。',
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
        'ownerOnly': 'スペースをエクスポートできるのはオーナーのみです。',
        'everyMember': 'すべてのメンバーがスペースをエクスポートできます。',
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
        'approve': '参加者はオーナーが承認します。',
        'joinAtOnce': 'コードを使うとすぐに参加できます。',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlowはこれらのルールを適用しますが、スペースにいる間は誰でもすべての内容を読め、スクリーンショットや手作業でのコピーも可能です。';

  @override
  String get spJoin => '参加';

  @override
  String get spAskedToJoin => '参加を申請しました。オーナーの承認を待っています。';

  @override
  String get spJoined => 'スペースに参加しました。';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': '先にアカウントにサインインしてください（プロフィール）。',
        'syncOff': '先に同期をオンにしてください（設定 → 同期）。スペースの鍵が同期で引き継がれます。',
        'offline': 'サーバーに接続できません。接続を確認して、もう一度お試しください。',
        'notAllowed': 'このスペースでのあなたの役割では、その操作はできません。',
        'noSuchInvitation': 'このコードは無効です。使用済み、取り消し済み、または期限切れです。',
        'alreadyMember': 'すでにこのスペースに参加しています。',
        'spaceFull': 'このスペースはすでにメンバーが10人です。',
        'tooManySpaces': 'すでに10個のスペースに参加しています。',
        'ownerMustHandOver': '退出する前に、他のメンバーをオーナーにしてください。',
        'changedSinceShown': '表示後に内容が変更されました。もう一度確認してください。',
        'cannotMove': '移動できません。',
        'exportNotAllowed': 'スペースのエクスポートルールにより、エクスポートできません。',
        'other': '問題が発生しました。もう一度お試しください。',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'スペースの詳細';

  @override
  String get spRename => 'スペース名を変更';

  @override
  String get spYourName => 'このスペースでのあなたの名前';

  @override
  String get spYourNameHint => '他のメンバーに表示されます';

  @override
  String get spMembers => 'メンバー';

  @override
  String get spWaiting => '参加申請中';

  @override
  String get spApprove => '承認';

  @override
  String get spTurnDown => '却下';

  @override
  String get spRemove => 'スペースから削除';

  @override
  String spRemoveConfirm(String name) {
    return '$nameを削除しますか？ スペースを開けなくなります。相手の端末に残るものは、スペースの退出ルールに従います。';
  }

  @override
  String spMakeRole(String role) {
    return '$roleにする';
  }

  @override
  String get spHandOver => 'オーナーにする';

  @override
  String spHandOverConfirm(String name) {
    return '$nameをオーナーにしますか？ あなたは編集者になります。';
  }

  @override
  String spYou(String name) {
    return '$name（あなた）';
  }

  @override
  String get spSomeone => 'メンバー';

  @override
  String spMemberActions(String name) {
    return '$nameの操作';
  }

  @override
  String get spInvite => '招待する';

  @override
  String get spInviteRole => '役割';

  @override
  String get spInviteKind => '参加方法';

  @override
  String get spInviteApprove => '参加者を承認する';

  @override
  String get spInviteAtOnce => 'すぐに参加';

  @override
  String get spInviteAtOnceWarning =>
      '使用される前にこのコードを入手した人は誰でも参加できます。本人にのみ送ってください。';

  @override
  String get spInviteMake => '招待を作成';

  @override
  String get spInviteReady => 'メッセージアプリなどで、これを本人に送ってください';

  @override
  String get spInviteCode => 'コード';

  @override
  String get spInviteLink => 'リンク';

  @override
  String get spCopy => 'コピー';

  @override
  String get spCopied => 'コピーしました。';

  @override
  String get spInviteQr => '招待のQRコード';

  @override
  String get spInviteOnce => '1人用、有効期間は7日間です。';

  @override
  String get spOpenInvitations => '未使用の招待';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · $dateまで';
  }

  @override
  String get spCancelInvitation => '招待を取り消す';

  @override
  String get spRules => 'ルール';

  @override
  String get spRuleLeave => 'メンバーが退出したとき';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'スペースが消える',
        'disappearWithExport': '先にエクスポートできる',
        'keepReadOnly': '読み取り専用のコピーを保持する',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'エクスポートできる人';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'オーナーのみ',
        'everyMember': 'すべてのメンバー',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => '招待の既定';

  @override
  String spRulesChanged(String name) {
    return 'オーナーが$nameのルールを変更しました。';
  }

  @override
  String get spGotIt => '了解';

  @override
  String get spExport => 'コピーをエクスポート';

  @override
  String get spExported => '保存しました。';

  @override
  String get spLeave => 'スペースから退出';

  @override
  String spLeaveConfirm(String name) {
    return '$nameから退出しますか？';
  }

  @override
  String get spDelete => '全員分のスペースを削除';

  @override
  String spDeleteConfirm(String name) {
    return '$nameを全員分削除しますか？ 誰も開けなくなります。';
  }

  @override
  String get spForget => 'このコピーを削除';

  @override
  String get spMoveTo => 'スペースへ移動…';

  @override
  String get spMoveOut => '個人へ移動…';

  @override
  String get spPickSpace => 'どのスペースへ移動しますか？';

  @override
  String spMoveTitle(String name) {
    return '$nameへ移動しますか？';
  }

  @override
  String spMoveBody(String name) {
    return '$nameの全員に次の内容が表示されます:';
  }

  @override
  String get spMoveOutBody => 'スペースから出るため、他のメンバーには削除されたのと同じになります。移動する内容:';

  @override
  String get spMoveNotes => 'メモ';

  @override
  String get spMoveDates => '日付と繰り返し';

  @override
  String spMoveMore(int n) {
    return 'ほか$n件';
  }

  @override
  String get spMoveStays => 'リマインダーと記録は自分用に残ります。';

  @override
  String get spMove => '移動';

  @override
  String get spMoved => '移動しました。';

  @override
  String spCannotMove(String reason) {
    return '移動できません: $reason';
  }

  @override
  String get spAssignedTo => '担当者';

  @override
  String get spNobody => 'なし';

  @override
  String get spAssignedToMe => '自分の担当';

  @override
  String spChangedBy(String name, String time) {
    return '$nameが変更、$time';
  }

  @override
  String get spSpaceDetails => '詳細';

  @override
  String get spNoSpaces => 'このビルドではスペースを利用できません。';

  @override
  String get spSyncNow => '今すぐ同期';

  @override
  String get navDocuments => 'ドキュメント';

  @override
  String get docNew => '新しいドキュメント';

  @override
  String get docNewSub => '新しいサブドキュメント';

  @override
  String get docTitleLabel => 'タイトル';

  @override
  String get docUntitled => '無題';

  @override
  String get docSearchHint => 'ドキュメントとタスクを検索';

  @override
  String get docEmpty => 'ドキュメントはまだありません。＋で追加し、中で[[と入力すると別のドキュメントにリンクできます。';

  @override
  String get docTrash => 'ゴミ箱';

  @override
  String get docTrashEmpty => 'ゴミ箱は空です。';

  @override
  String get docLoading => 'ドキュメントを読み込み中';

  @override
  String get docCouldNotLoad => 'ドキュメントを読み込めませんでした。';

  @override
  String docNoResults(String query) {
    return '「$query」は見つかりませんでした。';
  }

  @override
  String get docResultsDocuments => 'ドキュメント';

  @override
  String get docResultsTasks => 'タスク';

  @override
  String get docMoveUnder => '次の下へ移動…';

  @override
  String get docPickParent => '移動先の親';

  @override
  String get docTopLevel => '最上位';

  @override
  String get docHistory => '履歴';

  @override
  String get docLinkItem => 'タスクまたは目標にリンク…';

  @override
  String get docSaved => '保存済み';

  @override
  String get docSaving => '保存中…';

  @override
  String get docUnsaved => '未保存';

  @override
  String get docViewOnly => '閲覧のみ';

  @override
  String get docTitleEdit => 'タイトルを編集';

  @override
  String get docTitleDone => 'タイトルの編集を完了';

  @override
  String get docStopReading => '読み上げを停止';

  @override
  String get docLinksMenu => 'バックリンクとリンクした項目';

  @override
  String get docInTrash => 'このドキュメントはゴミ箱にあります。変更するには復元してください。';

  @override
  String get docUnreadable =>
      'このドキュメントは表示できません。新しいバージョンのLifeFlowで作成されたか、破損しています。履歴に開けるバージョンがあるかもしれません。';

  @override
  String get docGone => 'このドキュメントは存在しません。';

  @override
  String get docBacklinks => 'バックリンク';

  @override
  String get docNoBacklinks => 'このドキュメントへのリンクはまだありません。';

  @override
  String get docLinked => 'リンク済み';

  @override
  String get docNoLinked => 'タスク、イベント、目標にリンクしていません。';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: 'バックリンク$backlinks件',
      one: 'バックリンク1件',
      zero: 'バックリンクなし',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: 'リンク$linked件',
      one: 'リンク1件',
      zero: 'リンクなし',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'リンクを解除';

  @override
  String docRevision(int version) {
    return 'バージョン $version';
  }

  @override
  String get docReasonSave => '保存';

  @override
  String get docReasonConflict => '2台の端末での変更から保持';

  @override
  String get docReasonRestore => '以前のバージョンを復元';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'あなた';

  @override
  String docOnDevice(String who, String device) {
    return '$who、$device';
  }

  @override
  String get docRestoreVersion => 'このバージョンを復元';

  @override
  String get docRestored => '新しいバージョンとして復元しました。';

  @override
  String get docVersionUnreadable => 'このバージョンは表示できません。';

  @override
  String get docLinkPickerTitle => 'ドキュメントにリンク';

  @override
  String get docLinkPickerHint => 'ドキュメントを探す';

  @override
  String docCreateNamed(String title) {
    return '「$title」を作成';
  }

  @override
  String docLinkInTrash(String title) {
    return '「$title」はゴミ箱にあります。開くには復元してください。';
  }

  @override
  String get docLinkMissing => 'このリンク先のドキュメントは存在しません。';

  @override
  String docLinkCopied(String url) {
    return 'アドレスをコピーしました: $url';
  }

  @override
  String get docAttach => 'ファイルを添付';

  @override
  String docFileTooLarge(String size) {
    return 'このファイルは$sizeを超えています。';
  }

  @override
  String get docFileNotKept => 'ファイルを保持できませんでした。';

  @override
  String docFileElsewhere(String name, String size) {
    return '別の端末にあります · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return '読み取れません · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'コピーを保存';

  @override
  String docFileSaved(String name) {
    return '$nameのコピーを保存しました。';
  }

  @override
  String docTrashed(String title) {
    return '「$title」とそのサブドキュメントはゴミ箱にあります。';
  }

  @override
  String get docItemDocuments => 'ドキュメント';

  @override
  String get docPickItemTitle => 'タスクまたは目標にリンク';

  @override
  String get docPickItemHint => 'タスクを探す';

  @override
  String get docGoalsHeader => '目標';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'タスク',
        'event': 'イベント',
        'goal': '目標',
        'other': '項目',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => '存在しません';

  @override
  String get docItemTrashed => 'ゴミ箱にあります';

  @override
  String get docItemDone => '完了';

  @override
  String get docItemCancelled => 'キャンセル済み';

  @override
  String get docPlaceholder => 'ここに書きます。[[と入力するとドキュメントにリンクできます。';

  @override
  String get docToolParagraph => 'テキスト';

  @override
  String get docToolHeading1 => '見出し1';

  @override
  String get docToolHeading2 => '見出し2';

  @override
  String get docToolHeading3 => '見出し3';

  @override
  String get docToolBullet => '箇条書き';

  @override
  String get docToolNumbered => '番号付きリスト';

  @override
  String get docToolTodo => 'ToDo';

  @override
  String get docToolQuote => '引用';

  @override
  String get docToolCode => 'コードブロック';

  @override
  String get docToolBold => '太字';

  @override
  String get docToolItalic => '斜体';

  @override
  String get docToolUnderline => '下線';

  @override
  String get docToolStrike => '取り消し線';

  @override
  String get docToolInlineCode => 'コード';

  @override
  String get docToolLink => 'ドキュメントにリンク';

  @override
  String get docToolIndent => 'インデント';

  @override
  String get docToolOutdent => 'インデント解除';

  @override
  String get docToolUndo => '元に戻す';

  @override
  String get docToolRedo => 'やり直す';

  @override
  String get docChangedElsewhere =>
      '入力中に、このドキュメントが別の端末でも変更されました。両方のバージョンが履歴に残っています。';

  @override
  String get docOpenAgain => 'もう一度開く';

  @override
  String pdfOpen(String name) {
    return '$nameを開く';
  }

  @override
  String get pdfFind => 'PDF内を検索';

  @override
  String get pdfFindHint => '検索';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index / $count';
  }

  @override
  String get pdfNoMatches => '一致なし';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件一致',
      one: '1件一致',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => '検索中…';

  @override
  String get pdfPreviousMatch => '前の一致';

  @override
  String get pdfNextMatch => '次の一致';

  @override
  String get pdfCloseFind => '検索を閉じる';

  @override
  String get pdfZoomIn => '拡大';

  @override
  String get pdfZoomOut => '縮小';

  @override
  String get pdfPreviousPage => '前のページ';

  @override
  String get pdfNextPage => '次のページ';

  @override
  String pdfPageOf(int page, int count) {
    return '$page / $countページ';
  }

  @override
  String get pdfCopy => '選択したテキストをコピー';

  @override
  String get pdfCopied => '選択したテキストをコピーしました。';

  @override
  String get pdfCopyNotAllowed => 'このPDFはテキストのコピーが許可されていません。';

  @override
  String get pdfPasswordTitle => 'パスワード';

  @override
  String pdfPasswordPrompt(String name) {
    return '「$name」はパスワードで保護されています。';
  }

  @override
  String get pdfPasswordWrong => 'パスワードが正しくありません。もう一度お試しください。';

  @override
  String get pdfPasswordOpen => '開く';

  @override
  String get pdfNeedsPassword => 'このPDFはパスワードがないと開けません。';

  @override
  String get pdfCannotOpen => 'このPDFを開けません。破損している可能性があります。';

  @override
  String get pdfTryAgain => '再試行';

  @override
  String get docResultsFiles => 'PDFファイル内';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name、$pageページ';
  }

  @override
  String docFileHitIn(String title) {
    return '「$title」内';
  }

  @override
  String get docReadAloud => '読み上げ';

  @override
  String get ttsPlay => '読み上げ';

  @override
  String get ttsPause => '一時停止';

  @override
  String get ttsClose => '読み上げを停止';

  @override
  String get ttsPrevious => '前の文';

  @override
  String get ttsNext => '次の文';

  @override
  String ttsSentenceOf(int n, int count) {
    return '$n / $count文目';
  }

  @override
  String get ttsSpeed => '速度';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => '音声';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name（$locale）';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'ベトナム語',
        'en': '英語',
        'other': 'この言語',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'この端末には$languageの音声がありません。別の音声を選べます。';
  }

  @override
  String get ttsAddVoiceWindows =>
      '追加するには、Windowsの設定 → 時刻と言語 → 音声認識 → 音声の追加を開きます。';

  @override
  String get ttsAddVoiceAndroid =>
      '追加するには、Androidの設定 → テキスト読み上げの出力を開き、音声エンジン（例: Google音声サービス）の音声データをインストールします。';

  @override
  String get ttsNoVoices => 'この端末には読み上げ用の音声がありません。';

  @override
  String get ttsNothingToRead => 'このドキュメントには読み上げるテキストがありません。';

  @override
  String get ttsCouldNotRead => '音声が停止しました。この文を読み上げられませんでした。';

  @override
  String get ttsLoading => '音声を検索中…';

  @override
  String get aiAssistant => 'アシスタント';

  @override
  String get aiPlanMyDay => '今日の予定を立てる';

  @override
  String get aiFixConflicts => '重複を解消';

  @override
  String get aiPlanThisDay => 'アシスタントでこの日の予定を立てる';

  @override
  String get aiAskAssistant => 'アシスタントに質問';

  @override
  String aiDayLabel(String date) {
    return '日付: $date';
  }

  @override
  String get aiChangeDay => '日付を変更';

  @override
  String get aiYourNote => '補足はありますか？（任意）';

  @override
  String get aiWorking => 'アシスタントが作業中です…';

  @override
  String get aiStop => '停止';

  @override
  String get aiApprove => '承認';

  @override
  String get aiApproveAll => 'すべて承認';

  @override
  String get aiDismiss => '却下';

  @override
  String get aiRegenerate => '再生成';

  @override
  String get aiStatusProposed => '提案中';

  @override
  String get aiStatusApplied => '適用済み';

  @override
  String get aiStatusStale => '古い内容です。その後に変更がありました';

  @override
  String get aiStatusFailed => '適用できませんでした';

  @override
  String get aiStatusDismissed => '却下済み';

  @override
  String get aiNothingChangesUntil => '承認するまで何も変更されません。';

  @override
  String get aiNothingToPlan => 'その日に時間が未設定の未完了タスクはありません。';

  @override
  String get aiNoConflicts => 'その日に重複はありません。';

  @override
  String get aiNothingPlaced => 'アシスタントは何も配置しませんでした。';

  @override
  String get aiDeclinedNoEngine => '先にモデルを設定してください: 設定 → アシスタント。';

  @override
  String get aiDeclinedPrivacy => '許可したモデルにはこのデータを送信できないため、何も送信していません。';

  @override
  String get aiDeclinedSpace => 'アシスタントは個人スペースでのみ使えます。';

  @override
  String get aiFailNotReady => 'モデルの準備ができていません。設定 → アシスタントを確認してください。';

  @override
  String get aiFailUnauthorized => 'プロバイダーがキーを拒否しました。';

  @override
  String get aiFailRateLimited => 'プロバイダーから少し待つよう求められました。後でもう一度お試しください。';

  @override
  String get aiFailNetwork => 'プロバイダーに接続できません。';

  @override
  String get aiFailCap => '月間のトークン上限を超えるため、送信しませんでした。';

  @override
  String get aiFailRefused => 'モデルが回答を拒否しました。';

  @override
  String get aiFailMalformed => 'モデルの回答を読み取れませんでした。もう一度お試しください。';

  @override
  String get aiFailStopped => '停止しました。';

  @override
  String aiFailOther(String reason) {
    return '問題が発生しました: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'その日に空きがありません: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'この端末 · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'クラウド · $model';
  }

  @override
  String get aiConsentTitle => 'クラウドモデルに送信しますか？';

  @override
  String get aiConsentBody =>
      'これらの項目は非公開です。同意した場合にのみ、このリクエストに限ってクラウドモデルに送信されます。';

  @override
  String get aiConsentWaiting => '同意待ち';

  @override
  String get aiConsentLeftOut => '送信されません（許可されていません）';

  @override
  String get aiConsentSend => '送信';

  @override
  String get aiConsentWithout => 'これらを除いて送信';

  @override
  String get aiClassPublic => '公開';

  @override
  String get aiClassPersonal => '個人';

  @override
  String get aiClassConfidential => '非公開';

  @override
  String get aiClassRestricted => '健康・機密';

  @override
  String get aiHistory => '履歴';

  @override
  String get aiNoHistory => '会話はまだありません。';

  @override
  String get navArchive => 'アーカイブ';

  @override
  String get navTrash => 'ゴミ箱';

  @override
  String get shelfArchive => 'アーカイブ';

  @override
  String get shelfInside => '中身を見る';

  @override
  String get shelfUnarchive => 'アーカイブを解除';

  @override
  String shelfArchived(String title) {
    return '「$title」をアーカイブしました';
  }

  @override
  String shelfUnarchived(String title) {
    return '「$title」を戻しました';
  }

  @override
  String get shelfArchiveEmpty =>
      'アーカイブされた項目はありません。終わったものはアーカイブすると、削除されずに片付きます。';

  @override
  String get shelfTrashEmpty => 'ゴミ箱は空です。';

  @override
  String get shelfAll => 'すべて';

  @override
  String get shelfTasks => 'タスク';

  @override
  String get shelfLists => 'リスト';

  @override
  String get shelfEvents => 'イベント';

  @override
  String get shelfDocuments => 'ドキュメント';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほか$count件',
      one: 'ほか1件',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return '$place内';
  }

  @override
  String shelfWhenArchived(String date) {
    return '$dateにアーカイブ';
  }

  @override
  String shelfWhenTrashed(String date) {
    return '$dateにゴミ箱へ移動';
  }

  @override
  String get shelfMoveToTrash => 'ゴミ箱に移動';

  @override
  String get shelfRestore => '復元';

  @override
  String shelfRestored(String title) {
    return '「$title」を復元しました';
  }

  @override
  String get shelfDeleteForever => '完全に削除';

  @override
  String get shelfDeleteTitle => '完全に削除しますか？';

  @override
  String shelfDeleteBody(String title) {
    return '「$title」と関連するものを、この端末と他の端末から完全に削除します。この操作は元に戻せません。';
  }

  @override
  String get shelfDeletedForever => '完全に削除しました';

  @override
  String get shelfEmptyTrash => 'ゴミ箱を空にする';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return 'ゴミ箱の$_temp0を、この端末と他の端末から完全に削除します。この操作は元に戻せません。';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件を完全に削除しました',
      one: '1件を完全に削除しました',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'ゴミ箱の保持期間';

  @override
  String get shelfKeepHelp => 'この期間が過ぎると完全に削除されます。';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日',
      one: '1日',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'ゴミ箱を空にするまで';

  @override
  String get shelfShowScheduled => 'アーカイブした項目をカレンダーとタイムラインに表示';

  @override
  String get shelfShowScheduledHelp =>
      'スケジュール済みのアーカイブしたタスクとイベントを、そのまま表示します。オフにすると非表示になります。';

  @override
  String get navAssistant => 'アシスタント';

  @override
  String get aiChatHint => '予定やドキュメントについて質問するか、変更を依頼します';

  @override
  String get aiChatSend => '送信';

  @override
  String get aiNewChat => '新しいチャット';

  @override
  String get aiChatIntro =>
      'すべてのスペースのタスク、イベント、ドキュメントについて質問できます。アシスタントは、個人スペースのタスクの変更も提案できます。承認するまで何も変更されません。';

  @override
  String get aiNotAvailable => 'このバージョンのアプリではアシスタントを利用できません。';

  @override
  String get aiSettingsMenu => 'アシスタントの設定';

  @override
  String get aiYou => 'あなた';

  @override
  String get aiDeleteSession => '会話を削除';

  @override
  String get aiSessionDeleted => '会話をゴミ箱に移動しました';

  @override
  String get aiAskTitle => 'このドキュメントについて質問';

  @override
  String get aiAskHint => '質問';

  @override
  String get aiAsk => '質問する';

  @override
  String get aiSettingsHint => 'この端末のモデル、クラウドモデル、計画に使う時間帯';

  @override
  String get aiLocalModels => 'この端末のモデル';

  @override
  String get aiRecommended => 'おすすめ';

  @override
  String get aiSlowHere => 'この端末では低速です。非推奨';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · メモリ約$memory GB';
  }

  @override
  String get aiDownload => 'ダウンロード';

  @override
  String aiDownloading(int percent) {
    return 'ダウンロード中… $percent%';
  }

  @override
  String get aiUse => '使用';

  @override
  String get aiInUse => '使用中';

  @override
  String get aiDelete => '削除';

  @override
  String get aiOwnFile => '自分のファイル';

  @override
  String get aiUseModelFile => 'モデルファイル（GGUF）を使う';

  @override
  String get aiModelFilePath => 'GGUFファイルのパス';

  @override
  String get aiSlowWarningTitle => 'スマートフォンではローカルモデルは低速です';

  @override
  String get aiSlowWarningBody =>
      'スマートフォンでは、最小のモデルでも読み込みに約2分、回答に数分かかることがあります。ここでは、自分のキーを使うクラウドモデルの方が快適です。それでもダウンロードしますか？';

  @override
  String get aiDownloadAnyway => 'ダウンロードする';

  @override
  String aiDownloadBody(String size) {
    return '$sizeをダウンロードします。可能ならWi-Fiをご利用ください。';
  }

  @override
  String get aiPreferred => '最初に試す';

  @override
  String get aiEngineDevice => 'この端末のモデル';

  @override
  String get aiEngineCloud => 'クラウドモデル';

  @override
  String get aiCloud => 'クラウドモデル';

  @override
  String get aiCloudOn => 'クラウドモデルを使う';

  @override
  String get aiCloudOnHint => '既定ではオフです。非公開の項目は同意した場合のみ送信され、健康データは送信されません。';

  @override
  String get aiProvider => 'プロバイダー';

  @override
  String get aiAddress => 'アドレス（https://…）';

  @override
  String get aiKey => 'APIキー';

  @override
  String get aiKeySaved => 'このプロバイダーのキーが保存されています';

  @override
  String get aiNoKey => 'このプロバイダーのキーは保存されていません';

  @override
  String get aiSaveKey => 'キーを保存';

  @override
  String get aiForgetKey => 'キーを削除';

  @override
  String get aiModel => 'モデル';

  @override
  String get aiLoadModels => 'モデルを読み込む';

  @override
  String get aiCap => '月間トークン上限（空欄: 上限なし）';

  @override
  String aiUsed(int count) {
    return '今月は$countトークン使用';
  }

  @override
  String get aiHours => '1日の計画の時間帯';

  @override
  String get aiFrom => '開始';

  @override
  String get aiTo => '終了';

  @override
  String get aiLanguage => '計画の言語';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => '保存しました';

  @override
  String aiModelsFailed(String reason) {
    return 'モデルを読み込めませんでした: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'ダウンロードに失敗しました: $reason';
  }

  @override
  String get aiNotGguf => 'GGUFモデルファイルではありません。';

  @override
  String get extraOtherTimes => 'その他の時刻';

  @override
  String get extraNone => 'その他の時刻なし';

  @override
  String get extraAdd => '別の時刻を追加…';

  @override
  String extraAddTitle(String title) {
    return '$titleの別の時刻';
  }

  @override
  String extraChangeTitle(String title) {
    return '$titleのこの時刻を変更';
  }

  @override
  String get extraChange => 'この時刻を変更…';

  @override
  String get extraEditRepeat => 'この繰り返しを編集…';

  @override
  String get extraRemove => 'この時刻を削除';

  @override
  String get extraRemoveAll => 'これらの時刻をすべて削除';

  @override
  String extraRemoveTooltip(String what) {
    return '$whatを削除';
  }

  @override
  String get extraAnother => '別の時刻';

  @override
  String get extraMove => 'この時刻を移動…';

  @override
  String get extraUndoChange => 'この時刻の変更を元に戻す';

  @override
  String aiTerms(String provider) {
    return '$providerによるデータの使い方（利用規約）';
  }

  @override
  String get aiTermsCopied => 'リンクをコピーしました。ブラウザで開いてください';

  @override
  String get calScheduleEvent => 'ここにイベントをスケジュール…';

  @override
  String get calPickEvent => 'どのイベントをスケジュールしますか？';

  @override
  String get calFilterTitle => 'タイトルで絞り込み';

  @override
  String get calNoTasks => 'タスクはまだありません。';

  @override
  String get calNoEvents =>
      'スケジュールできるイベントがありません。キャンセルしたイベントは、先にキャンセルを解除してください。';

  @override
  String get calNoMatch => '一致するものはありません。';

  @override
  String spSpaceNow(String name) {
    return 'スペース: $name';
  }

  @override
  String get spCollapse => 'スペースを折りたたむ';

  @override
  String get docToolColor => '文字色';

  @override
  String get docToolHighlight => 'ハイライト';

  @override
  String get docColorNone => '色なし';

  @override
  String get docHighlightNone => 'ハイライトなし';

  @override
  String get colRed => '赤';

  @override
  String get colOrange => 'オレンジ';

  @override
  String get colGreen => '緑';

  @override
  String get colBlue => '青';

  @override
  String get colPurple => '紫';

  @override
  String get colGrey => 'グレー';

  @override
  String get colYellow => '黄';

  @override
  String get colPink => 'ピンク';

  @override
  String get docKeepReading => '読み続ける';

  @override
  String get docAdd => '追加';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システムの言語';

  @override
  String get languageSystemHint => 'LifeFlowが対応していれば端末の言語を使い、対応していなければ英語を使います。';

  @override
  String get languageChoose => '言語を選択';

  @override
  String get languageNote => '一部は未翻訳のため、英語のまま表示されます。';

  @override
  String get docViewAs => '表示形式';

  @override
  String get docViewList => 'リスト';

  @override
  String get docViewGrid => 'グリッド';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'サブドキュメント$count件',
      one: 'サブドキュメント1件',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => '1階層上へ';

  @override
  String get docGridFolderEmpty => 'ここにサブドキュメントはありません。';

  @override
  String docCardLabel(String title, String date) {
    return '$title、$date';
  }

  @override
  String get docAddPdf => 'PDFを追加';

  @override
  String get docAddPdfHint => 'ファイルを含むドキュメント';

  @override
  String docNotPdf(String name) {
    return '$nameはPDFファイルではありません。';
  }

  @override
  String get docPdfNotAttached => 'ドキュメントは作成されましたが、PDFを追加できませんでした。';

  @override
  String get docOpenLinked => '開く';

  @override
  String get docPreviewEmpty => 'このドキュメントは空です。';

  @override
  String get docPreviewMore => 'ドキュメントには続きがあります。';

  @override
  String get docPreviewOpenHint => '開くと全文を読めます。ここで読み続けることもできます。';

  @override
  String get spExpand => 'スペースを表示';

  @override
  String get calDoneReopens => '完了 · スケジュールすると再度開きます';

  @override
  String get calCancelledEvent => 'キャンセル済み · 先にキャンセルを解除してください';
}
