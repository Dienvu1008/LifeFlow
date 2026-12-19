// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get profiles => 'Профили';

  @override
  String get couldNotLoadProfiles => 'Не удалось загрузить профили.';

  @override
  String get profilesOnThisDevice => 'Профили на этом устройстве';

  @override
  String get active => 'Активен';

  @override
  String get signInToOpen => 'Войдите, чтобы открыть';

  @override
  String get switchLabel => 'Переключить';

  @override
  String deleteValue(Object value) {
    return 'Удалить «$value»?';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get deleteProfile => 'Удалить профиль';

  @override
  String get loadingProfiles => 'Загрузка профилей';

  @override
  String deleteValue2(Object value) {
    return 'Удалить $value';
  }

  @override
  String get appearance => 'Оформление';

  @override
  String get system => 'Системная';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Тёмная';

  @override
  String get settings => 'Настройки';

  @override
  String get tasks => 'Задачи';

  @override
  String get movingATaskWithSubtasksTo =>
      'Перемещение задачи с подзадачами в корзину';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Оставленные подзадачи поднимутся на один уровень.';

  @override
  String get thisSettingCouldNotBeLoaded =>
      'Не удалось загрузить эту настройку.';

  @override
  String get askEveryTime => 'Спрашивать каждый раз';

  @override
  String get moveTheSubtasksToTheTrash => 'Перемещать подзадачи в корзину тоже';

  @override
  String get keepTheSubtasks => 'Оставлять подзадачи';

  @override
  String get about => 'О приложении';

  @override
  String get openSourceLicenses => 'Лицензии открытого ПО';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Лицензии программ, на которых построен LifeFlow.';

  @override
  String get calendar => 'Календарь';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'Не удалось загрузить эти настройки.';

  @override
  String get weekStartsOn => 'Неделя начинается с';

  @override
  String get monday => 'Понедельник';

  @override
  String get sunday => 'Воскресенье';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Новые ежемесячные повторы в месяце без этого числа';

  @override
  String get forExampleThe31stInApril =>
      'Например, 31-е в апреле. Существующие повторы сохраняют свой выбор.';

  @override
  String get skipThatMonth => 'Пропускать этот месяц';

  @override
  String get useTheLastDayOfThe => 'Использовать последний день месяца';

  @override
  String get mostItemsInOneView => 'Максимум элементов в одном виде';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Максимальный период в днях';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Напоминания';

  @override
  String get theReminderStatusCouldNotBe =>
      'Не удалось определить состояние напоминаний.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Это устройство не показывает напоминания.';

  @override
  String get notificationsAreOffForLifeflow => 'Уведомления LifeFlow отключены';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Включите LifeFlow в настройках уведомлений системы, чтобы видеть напоминания.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Напоминания не будут показываться, пока не будет дано разрешение.';

  @override
  String get allow => 'Разрешить';

  @override
  String get remindersAreOn => 'Напоминания включены';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Напоминания могут приходить с опозданием на несколько минут';

  @override
  String get allowExactRemindersToGetThem =>
      'Разрешите точные напоминания, чтобы получать их минута в минуту.';

  @override
  String get save => 'Сохранить';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'От $min до $max';
  }

  @override
  String get account => 'Аккаунт';

  @override
  String get signOut => 'Выйти';

  @override
  String get signIn => 'Войти';

  @override
  String get signInIsNotConfiguredIn => 'Вход не настроен в этой сборке.';

  @override
  String get signOut2 => 'Выйти?';

  @override
  String get moveYourDataToThisAccount => 'Перенести данные в этот аккаунт?';

  @override
  String get newSpace => 'Новое пространство';

  @override
  String get moveMyData => 'Перенести данные';

  @override
  String get orUseEmail => 'или по электронной почте';

  @override
  String get signingIn => 'Вход';

  @override
  String get email => 'Электронная почта';

  @override
  String get password => 'Пароль';

  @override
  String get yourData => 'Ваши данные';

  @override
  String get exportThisProfile => 'Экспортировать этот профиль';

  @override
  String get restoreFromAFile => 'Восстановить из файла';

  @override
  String get undoLastRestore => 'Отменить последнее восстановление';

  @override
  String get exportThisProfile2 => 'Экспортировать этот профиль?';

  @override
  String get exportLabel => 'Экспорт';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Этот файл отличается от профиля';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Только в файле: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Только на этом устройстве: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Перезаписать всё';

  @override
  String get merge => 'Объединить';

  @override
  String get useTheNewerVersion => 'Использовать более новую версию';

  @override
  String get addWhatIsOnlyInThe => 'Добавить то, что есть только в файле';

  @override
  String get someSubtasksWouldNotFit => 'Некоторые подзадачи не поместятся';

  @override
  String get keepThisDeviceSParents => 'Сохранить родителей с этого устройства';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'Идёт сессия фокуса';

  @override
  String get endItFirstOnlyOneSession =>
      'Сначала завершите её: одновременно может идти только одна сессия.';

  @override
  String get openIt => 'Открыть';

  @override
  String get endTheSession => 'Завершить сессию?';

  @override
  String get keepGoing => 'Продолжить';

  @override
  String get pomodoro => 'Помодоро';

  @override
  String get stopwatch => 'Секундомер';

  @override
  String get countsUpUntilYouEndIt => 'Отсчёт идёт, пока вы его не завершите.';

  @override
  String get start => 'Старт';

  @override
  String get focus => 'Фокус';

  @override
  String get timeIsUp => 'Время вышло';

  @override
  String get paused => 'На паузе';

  @override
  String focusedValue(Object value) {
    return 'В фокусе: $value';
  }

  @override
  String get end => 'Завершить';

  @override
  String get cancelTheSession => 'Отменить сессию?';

  @override
  String get nothingIsRecorded => 'Ничего не будет записано.';

  @override
  String get keepIt => 'Оставить';

  @override
  String get cancelIt => 'Отменить';

  @override
  String get cancelSession => 'Отменить сессию';

  @override
  String get yourStopwatchIsStillRunning => 'Секундомер всё ещё идёт';

  @override
  String get endNow => 'Завершить сейчас';

  @override
  String get resume => 'Продолжить';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Помодоро закончилось, пока LifeFlow был закрыт';

  @override
  String get discard => 'Отбросить';

  @override
  String get countUntilNow => 'Считать до текущего момента';

  @override
  String get countUntilItEnded => 'Считать до окончания';

  @override
  String get aFocusSessionCouldNotBe => 'Не удалось восстановить сессию фокуса';

  @override
  String get minutes => 'Минуты';

  @override
  String get close => 'Закрыть';

  @override
  String get endFocus => 'Завершить фокус';

  @override
  String get changeAClosedPeriod => 'Изменить закрытый период?';

  @override
  String get changeIt => 'Изменить';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Привычка и цель: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Не удалось загрузить эту задачу.';

  @override
  String get thisTaskNoLongerExists => 'Эта задача больше не существует.';

  @override
  String get trackAsAHabit => 'Отслеживать как привычку';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Каждый период сохраняется как выполненный или пропущенный (или достигнутый, если есть цель).';

  @override
  String get habitsUsuallyRepeat => 'Привычки обычно повторяются';

  @override
  String get withoutARepeatThisHabitHas =>
      'Без повтора у привычки один период.';

  @override
  String get everyDay => 'Каждый день';

  @override
  String get addATargetToMeasureProgress =>
      'Добавьте цель, чтобы измерять прогресс.';

  @override
  String get iTickIt => 'Отмечаю сам';

  @override
  String get fromMeasurements => 'По измерениям';

  @override
  String get add => 'Добавить';

  @override
  String get noRunningPeriod => 'Нет текущего периода';

  @override
  String get addAPastValue => 'Добавить прошлое значение';

  @override
  String get noEndedPeriodsYet => 'Завершённых периодов пока нет.';

  @override
  String get noMeasurementsYet => 'Измерений пока нет.';

  @override
  String get correct => 'Исправить…';

  @override
  String get withdraw => 'Отозвать';

  @override
  String get theDayItCountsFor => 'День, за который засчитывается';

  @override
  String get target => 'Цель';

  @override
  String get loading => 'Загрузка';

  @override
  String get removeTarget => 'Удалить цель';

  @override
  String get currentStreak => 'Текущая серия';

  @override
  String get last30Days => 'Последние 30 дней';

  @override
  String get allTime => 'За всё время';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Действия для значения $value из $value2';
  }

  @override
  String get correctTheValue => 'Исправить значение';

  @override
  String get value2 => 'Значение';

  @override
  String get noteOptional => 'Заметка (необязательно)';

  @override
  String get typeLabel => 'Тип';

  @override
  String get unit => 'Единица';

  @override
  String get eachPeriodCountsThe => 'Каждый период учитывает';

  @override
  String get goals => 'Цели';

  @override
  String get archived => 'В архиве';

  @override
  String get trash => 'Корзина';

  @override
  String get couldNotLoadTheGoals => 'Не удалось загрузить цели.';

  @override
  String get restore => 'Восстановить';

  @override
  String get edit => 'Изменить…';

  @override
  String get markAsDone => 'Отметить выполненной';

  @override
  String get markAsActive => 'Отметить активной';

  @override
  String get archive => 'Архивировать';

  @override
  String get unarchive => 'Вернуть из архива';

  @override
  String get moveToTrash => 'В корзину';

  @override
  String get thisGoalIsInTheTrash =>
      'Эта цель в корзине или больше не существует.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'В архиве: чтобы изменить, верните из архива.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'При наличии этапов прогресс считается по отмеченным этапам.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Этапов нет. Без них прогресс считается по связанным задачам и привычкам.';

  @override
  String dueValue(Object value) {
    return 'Срок: $value';
  }

  @override
  String get remove => 'Удалить';

  @override
  String get addMilestone => 'Добавить этап';

  @override
  String get nothingLinkedYet => 'Пока ничего не связано.';

  @override
  String get linkATaskOrHabit => 'Связать задачу или привычку';

  @override
  String get linkAnEvent => 'Связать событие';

  @override
  String goalsForTitle(Object title) {
    return 'Цели для «$title»';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Целей пока нет. Добавьте цель на вкладке «Цели».';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Цель';

  @override
  String get project => 'Проект';

  @override
  String get newGoalOrProject => 'Новая цель или проект';

  @override
  String get loadingGoals => 'Загрузка целей';

  @override
  String progressValue(Object value) {
    return 'Прогресс: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Действия для «$title»';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Действия для этапа «$title»';
  }

  @override
  String clearLabel(Object label) {
    return 'Очистить: $label';
  }

  @override
  String get title => 'Название';

  @override
  String get descriptionOptional => 'Описание (необязательно)';

  @override
  String get targetDate => 'Целевая дата';

  @override
  String get due => 'Срок';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '«$title» перемещено в корзину. Её задачи и события сохранены.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Событие сохранено, а напоминания нет: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Событие перемещено в корзину.';

  @override
  String get allDayAllDayEventsNever =>
      'Весь день. События на весь день не считаются пересекающимися.';

  @override
  String get noCalendar => 'Без календаря';

  @override
  String get undo => 'Отменить';

  @override
  String get locationOptional => 'Место (необязательно)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Расписание: $taskTitle';
  }

  @override
  String get removeSchedule => 'Удалить расписание';

  @override
  String get calendars => 'Календари';

  @override
  String get couldNotLoadTheCalendars => 'Не удалось загрузить календари.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Календарей пока нет. События могут быть и без календаря.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Переместить «$name» в корзину?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Его события останутся без календаря.';

  @override
  String get newCalendar => 'Новый календарь';

  @override
  String editName(Object name) {
    return 'Изменить: $name';
  }

  @override
  String get editCalendar => 'Изменить календарь';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Переместить «$name» в корзину';
  }

  @override
  String get name => 'Название';

  @override
  String get timeZone => 'Часовой пояс';

  @override
  String get repeat => 'Повтор';

  @override
  String get every => 'Каждые';

  @override
  String get withNoDayChosenItRepeats =>
      'Если день не выбран, повтор приходится на день недели начала.';

  @override
  String get lastDate => 'Последняя дата';

  @override
  String get thisDevice => 'Это устройство';

  @override
  String get custom => 'Другое…';

  @override
  String get atADateAndTime => 'В указанную дату и время…';

  @override
  String get addReminder => 'Добавить напоминание';

  @override
  String get setADateToBeReminded =>
      'Укажите дату, чтобы получить напоминание заранее.';

  @override
  String get remindBefore => 'Напомнить за';

  @override
  String labelTime(Object label) {
    return 'Время: $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Удалить время: $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Удалить: $label';
  }

  @override
  String get number => 'Число';

  @override
  String get times => 'Раз';

  @override
  String get search => 'Поиск';

  @override
  String get remindAt => 'Напомнить в';

  @override
  String get openNavigationMenu => 'Открыть меню навигации';

  @override
  String storageWarningMessage(Object message) {
    return 'Предупреждение о хранилище. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'В обоих, но различаются: $differing (новее в файле: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Профиль станет точной копией файла. Элементы, которые есть только на этом устройстве, переместятся в корзину.';

  @override
  String get restoreMergeHint =>
      'Данные этого устройства сохранятся, а из файла будет взято то, что вы выберете ниже.';

  @override
  String get restoreNewerHint =>
      'Если элемент есть в обоих местах, останется изменённый позже.';

  @override
  String get restoreUndoHint =>
      'Текущие данные сохраняются, поэтому восстановление можно будет отменить.';

  @override
  String focusEndQuestion(Object duration) {
    return 'В фокусе: $duration. Сохранение записывает отработанное время, но не завершает задачу.';
  }

  @override
  String get timeIsUpLower => 'время вышло';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Фокус: $what, $time. Открыть';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Фокус: $what, $time, на паузе. Открыть';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · на паузе';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes мин. Как сохранить?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Сессия оставлена как была сохранена, для неё ничего не записано ($reason). Можно начать новую сессию.';
  }

  @override
  String get eventRepeatHint =>
      'Изменения здесь применяются при каждом повторе этого события. Чтобы изменить только одно вхождение, используйте его действия в календаре.';

  @override
  String get closedPeriodContent =>
      'Этот период закончился, его результат сохранён. Изменение будет оценено по цели, которая была тогда, и будет записано.';

  @override
  String goalUnlink(Object item) {
    return 'Отвязать: $item';
  }

  @override
  String get goalUnlinkItem => 'элемент';

  @override
  String drawerProfileLabel(Object name) {
    return 'Профиль: $name. Открыть профили';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Профиль: $name, $status. Открыть профили';
  }

  @override
  String get ovEmpty => 'Задач пока нет. Нажмите «+», чтобы добавить первую.';

  @override
  String get ovLoading => 'Загрузка задач';

  @override
  String get ovLoadError => 'Не удалось загрузить задачи.';

  @override
  String get ovNotInAList => 'Вне списка';

  @override
  String get ovAddMenu => 'Добавить';

  @override
  String get ovCloseAddMenu => 'Закрыть меню добавления';

  @override
  String get ovAddTask => 'Добавить задачу';

  @override
  String get ovNewList => 'Новый список';

  @override
  String get ovNewEvent => 'Новое событие';

  @override
  String get ovNewTask => 'Новая задача';

  @override
  String get ovNewSubtask => 'Новая подзадача';

  @override
  String get ovRenameTask => 'Переименовать задачу';

  @override
  String get ovRenameList => 'Переименовать список';

  @override
  String get ovRename => 'Переименовать';

  @override
  String get ovFocus => 'Фокус…';

  @override
  String get ovSchedule => 'Расписание…';

  @override
  String get ovHabitAndTarget => 'Привычка и цель…';

  @override
  String get ovGoals => 'Цели…';

  @override
  String get ovAddSubtask => 'Добавить подзадачу';

  @override
  String get ovAddEvent => 'Добавить событие';

  @override
  String get ovColour => 'Цвет…';

  @override
  String get ovMoveUp => 'Выше';

  @override
  String get ovMoveDown => 'Ниже';

  @override
  String get ovIndent => 'Сделать подзадачей задачи выше';

  @override
  String get ovOutdent => 'Поднять на уровень выше';

  @override
  String get ovMoveToList => 'Переместить в список…';

  @override
  String get ovMoveToListTitle => 'Переместить в список';

  @override
  String get ovNoList => 'Без списка';

  @override
  String get ovColourTitle => 'Цвет';

  @override
  String get ovNoColour => 'Без цвета';

  @override
  String get ovColorRed => 'Красный';

  @override
  String get ovColorOrange => 'Оранжевый';

  @override
  String get ovColorAmber => 'Янтарный';

  @override
  String get ovColorOlive => 'Оливковый';

  @override
  String get ovColorGreen => 'Зелёный';

  @override
  String get ovColorTeal => 'Бирюзовый';

  @override
  String get ovColorCyan => 'Голубой';

  @override
  String get ovColorBlue => 'Синий';

  @override
  String get ovColorIndigo => 'Индиго';

  @override
  String get ovColorPurple => 'Фиолетовый';

  @override
  String get ovColorPink => 'Розовый';

  @override
  String get ovColorBrown => 'Коричневый';

  @override
  String ovComplete(Object title) {
    return 'Выполнить: $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Отметить невыполненной: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Выполнено по измерениям: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Развернуть: $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Свернуть: $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Перетащите «$title», чтобы переместить';
  }

  @override
  String ovListTrashed(Object title) {
    return '«$title» перемещён в корзину вместе с задачами и событиями.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Событие: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
      zero: 'Пусто',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Лента';

  @override
  String get tlGoToToday => 'К сегодняшнему дню';

  @override
  String get tlAllDay => 'Весь день';

  @override
  String get tlNothingPlanned =>
      'Пока ничего не запланировано. Здесь появятся запланированные задачи и события.';

  @override
  String get tlNothingThisDay => 'Ничего не запланировано.';

  @override
  String get tlShowMonth => 'Показать календарь месяца';

  @override
  String get tlHideMonth => 'Скрыть календарь месяца';

  @override
  String get tlTruncated => 'Показано не всё';

  @override
  String get tlTruncatedHint =>
      'Элементов больше, чем позволяет лимит в разделе «Настройки» → «Календарь».';

  @override
  String get tlLoading => 'Загрузка ленты';

  @override
  String tlOverdue(int count) {
    return 'Просрочено ($count)';
  }

  @override
  String get tlShowOverdue => 'Показать просроченные задачи';

  @override
  String get tlHideOverdue => 'Скрыть просроченные задачи';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'День';

  @override
  String get calWeek => 'Неделя';

  @override
  String get calMonth => 'Месяц';

  @override
  String get calYear => 'Год';

  @override
  String get calGoToToday => 'К сегодняшнему дню';

  @override
  String get calPrevious => 'Назад';

  @override
  String get calNext => 'Вперёд';

  @override
  String get calZoomIn => 'Увеличить';

  @override
  String get calZoomOut => 'Уменьшить';

  @override
  String get calShowNight => 'Показать ночные часы';

  @override
  String get calHideNight => 'Скрыть ночные часы';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to скрыто. Показать';
  }

  @override
  String get calOpenTimeline => 'Открыть ленту';

  @override
  String get calMore => 'Ещё';

  @override
  String get moreOptions => 'Другие параметры';

  @override
  String get calManageCalendars => 'Управление календарями';

  @override
  String get calNewEvent => 'Новое событие';

  @override
  String get calNewTask => 'Новая задача';

  @override
  String get calScheduleTask => 'Запланировать задачу сюда…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date, $time';
  }

  @override
  String get calPickTask => 'Какую задачу запланировать?';

  @override
  String get calNoUnscheduled => 'У всех открытых задач уже есть расписание.';

  @override
  String get calNow => 'Сейчас';

  @override
  String get calLoading => 'Загрузка календаря';

  @override
  String get calLoadError => 'Не удалось загрузить календарь.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
      zero: 'ничего не запланировано',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Ночные часы';

  @override
  String get calNightHoursHint =>
      'Скрыты в видах «День» и «Неделя», пока не будут показаны.';

  @override
  String calNightFrom(Object time) {
    return 'С $time';
  }

  @override
  String calNightTo(Object time) {
    return 'До $time';
  }

  @override
  String get navOverview => 'Обзор';

  @override
  String get navTimeline => 'Лента';

  @override
  String get navCalendar => 'Календарь';

  @override
  String get navHabits => 'Привычки';

  @override
  String get navFocus => 'Фокус';

  @override
  String get fsToday => 'Сегодня';

  @override
  String get fsLast7 => 'Последние 7 дней';

  @override
  String get fsAllTime => 'За всё время';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сессии',
      many: '$count сессий',
      few: '$count сессии',
      one: '$count сессия',
      zero: 'Нет сессий',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'Последние 14 дней';

  @override
  String get fsByTask => 'По задачам';

  @override
  String get fsNoTask => 'Фокус без задачи';

  @override
  String get fsGoneTask => 'Удалённая задача';

  @override
  String fsLastDay(String date) {
    return 'Последняя: $date';
  }

  @override
  String get fsEmpty =>
      'Пока не засчитано ни одной сессии фокуса. Начните её кнопкой таймера и сохраните в конце.';

  @override
  String get fsStart => 'Начать сессию фокуса';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get fsLessThanMinute => 'Меньше минуты';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Фокус на этой задаче';

  @override
  String get fsTaskNone => 'По этой задаче фокус ещё не засчитан.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return 'в среднем $time за сессию';
  }

  @override
  String get fsRecent => 'Недавние сессии';

  @override
  String continueWithProvider(String provider) {
    return 'Продолжить через $provider';
  }

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get createAccountButton => 'Создать аккаунт';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get yourName => 'Ваше имя';

  @override
  String get confirmPassword => 'Повторите пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String passwordHint(int count) {
    return 'Не менее $count символов';
  }

  @override
  String passwordTooShort(int count) {
    return 'Используйте не менее $count символов.';
  }

  @override
  String get passwordsDiffer => 'Пароли не совпадают.';

  @override
  String get enterValidEmail => 'Введите правильный адрес эл. почты.';

  @override
  String get emailCodeTitle => 'Введите код';

  @override
  String codeSentConfirm(String email) {
    return 'Мы отправили 6-значный код на $email, чтобы подтвердить новый аккаунт. Если у этого адреса уже есть аккаунт, код не придёт: войдите или сбросьте пароль.';
  }

  @override
  String codeSentReset(String email) {
    return 'Если у $email есть аккаунт, 6-значный код для нового пароля уже в пути.';
  }

  @override
  String get checkSpam =>
      'Не пришло? Проверьте папку «Спам» или отправьте новый код.';

  @override
  String get emailCode => '6-значный код';

  @override
  String get enterSixDigits => 'Введите 6 цифр из письма.';

  @override
  String get sendNewCode => 'Отправить новый код';

  @override
  String get newCodeSent => 'Новый код уже в пути.';

  @override
  String get confirmAndSignIn => 'Подтвердить и войти';

  @override
  String get resetPasswordTitle => 'Сброс пароля';

  @override
  String get resetPasswordIntro =>
      'Введите адрес эл. почты аккаунта. Мы пришлём код, чтобы вы выбрали новый пароль.';

  @override
  String get sendCode => 'Отправить код';

  @override
  String get savePasswordAndSignIn => 'Сохранить и войти';

  @override
  String get passwordChanged => 'Пароль изменён. Вы вошли.';

  @override
  String get accountCreated => 'Аккаунт создан. Вы вошли.';

  @override
  String get authWrongCode => 'Код неверный или устарел. Отправьте новый.';

  @override
  String get authTooMany =>
      'Слишком много попыток. Попробуйте через несколько минут.';

  @override
  String get authWeakPassword =>
      'Пароль слишком простой. Используйте более длинный, с буквами и цифрами.';

  @override
  String get authAccountExists =>
      'Аккаунт с этим адресом уже есть. Войдите или сбросьте пароль.';

  @override
  String get authInvalidEmail => 'Этот адрес эл. почты использовать нельзя.';

  @override
  String get apCompleteButton => 'Флажок «выполнено» у элементов';

  @override
  String get apCompleteButtonHint =>
      'В обзоре, на ленте времени и в календаре. Выкл.: отмечайте выполнение в меню параметров элемента.';

  @override
  String get itMarkCompleted => 'Отметить как выполненное';

  @override
  String get itMarkNotCompleted => 'Отметить как невыполненное';

  @override
  String tpColourFromRoot(String title) {
    return 'Как у $title';
  }

  @override
  String get placeSection => 'Место';

  @override
  String get placeNameHint => 'Например: Корпус А';

  @override
  String get placeDetail => 'Подробности';

  @override
  String get placeDetailHint => 'Например: ворота B, 10-й этаж, комната 1016';

  @override
  String get placePoint => 'Точка на карте';

  @override
  String get placePointHint =>
      'Вставьте ссылку на карту или введите 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'На карте: $point';
  }

  @override
  String get placeNotFound =>
      'В этом тексте нет точки на карте. Вставьте ссылку на карту или два числа.';

  @override
  String get placeReadShortLink => 'Прочитать короткую ссылку';

  @override
  String get placeShortLinkFailed =>
      'Не удалось прочитать короткую ссылку. Откройте её в браузере и скопируйте полный адрес.';

  @override
  String get placeAdd => 'Добавить место';

  @override
  String get placeEdit => 'Изменить место';

  @override
  String get placeRemove => 'Удалить';

  @override
  String get placeOpenMap => 'Открыть на карте';

  @override
  String get linksSection => 'Ссылки';

  @override
  String get linkAdd => 'Добавить ссылку';

  @override
  String get linkEdit => 'Изменить ссылку';

  @override
  String get linkRemove => 'Удалить ссылку';

  @override
  String get linkUrl => 'Веб-адрес';

  @override
  String get linkTitle => 'Название (необязательно)';

  @override
  String get linkInvalid => 'Введите веб-адрес, например https://example.com.';

  @override
  String get linkOpenFailed => 'Не удалось открыть.';

  @override
  String get docLinkOne => 'Связать документ';

  @override
  String docUnlinkFrom(String title) {
    return 'Убрать связь с $title';
  }

  @override
  String get clSection => 'Чек-лист';

  @override
  String clForDate(String date) {
    return 'Чек-лист на $date';
  }

  @override
  String get clForThisTime => 'Чек-лист на этот раз';

  @override
  String get clAddHint => 'Добавить пункт';

  @override
  String get clAdd => 'Добавить';

  @override
  String get clEdit => 'Изменить пункт';

  @override
  String clRemove(String text) {
    return 'Удалить «$text»';
  }

  @override
  String clTick(String text) {
    return 'Отметить «$text»';
  }

  @override
  String clUntick(String text) {
    return 'Снять отметку «$text»';
  }

  @override
  String clProgress(int done, int total) {
    return '$done из $total';
  }

  @override
  String get clPerTimeHint =>
      'Отмечается для каждого раза: откройте раз в Ленте или в Календаре. Изменения здесь — для всех раз.';

  @override
  String get clOwnNote => 'У этого раза свой список.';

  @override
  String get clFollowNote =>
      'Список задачи, отмеченный для этого раза. Изменение здесь — только для этого раза.';

  @override
  String get clEmptyOwn => 'На этот раз в списке ничего нет.';

  @override
  String get clCopyEarlier => 'Скопировать список прошлого раза…';

  @override
  String get clEarlierTitle => 'Какой список скопировать?';

  @override
  String get clNoEarlier => 'Пока ни у одного другого раза нет своего списка.';

  @override
  String get clAnotherTime => 'Другой раз';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пункта',
      many: '$count пунктов',
      few: '$count пункта',
      one: '$count пункт',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Действия с чек-листом';

  @override
  String clTooMany(int max) {
    return 'В чек-листе не больше $max пунктов.';
  }

  @override
  String get filesSection => 'Файлы';

  @override
  String get filesAdd => 'Добавить файл или изображение';

  @override
  String get filesRemove => 'Убрать файл';

  @override
  String filesAlready(String name) {
    return '«$name» уже здесь.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · на другом устройстве';
  }

  @override
  String get filesElsewhereShort => 'На другом устройстве';

  @override
  String get filesUnreadableShort => 'Не читается';

  @override
  String get filesOnThisDevice =>
      'Файлы остаются на устройстве, где их добавили; другие устройства показывают их названия.';

  @override
  String get tvScope => 'Изменения касаются';

  @override
  String get tvEveryTime => 'Всех раз';

  @override
  String get tvThisRepeat => 'Этого повтора';

  @override
  String tvOnlyDate(String date) {
    return 'Только $date';
  }

  @override
  String get tvOnlyThisTime => 'Только этого раза';

  @override
  String get tvFromTask => 'Как у задачи';

  @override
  String get tvFromRepeat => 'Как у всех раз этого повтора';

  @override
  String get tvSetHere => 'Изменено здесь';

  @override
  String get tvClear => 'Отменить это изменение';

  @override
  String get tvChooseSubtasks => 'Выбрать подзадачи…';

  @override
  String get tvSubtasksTitle => 'Подзадачи этих раз';

  @override
  String get tvAllSubtasks => 'Все подзадачи';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return 'Подзадачи: $shown из $total';
  }

  @override
  String get clRepeatOwnNote =>
      'Каждый раз этого повтора начинается с этого списка.';

  @override
  String get clRepeatFollowNote =>
      'Список задачи. Изменение здесь — для всех раз этого повтора.';

  @override
  String get clFollowRepeatNote =>
      'Список этого повтора, отмеченный для этого раза. Изменение здесь — только для этого раза.';

  @override
  String get lockTitle => 'Закрепить подзадачи';

  @override
  String get lockHint =>
      'Они остаются на своих местах в Обзоре: их нельзя перетащить или переместить.';

  @override
  String get lockLock => 'Закрепить подзадачи';

  @override
  String get lockUnlock => 'Открепить подзадачи';

  @override
  String subtreeCount(int done, int total) {
    return 'Подзадачи: $done из $total';
  }

  @override
  String subtreeRemove(String title) {
    return 'Убрать «$title» из этого раза';
  }

  @override
  String get timePageTitle => 'Этот раз';

  @override
  String get timeOpenDetails => 'Подробности этого раза';

  @override
  String get timeOpenWholeTask => 'Открыть задачу целиком';

  @override
  String get timeOpenWholeEvent => 'Открыть событие целиком';

  @override
  String get timeRenameThis => 'Переименовать этот раз';

  @override
  String get timeChangePlaceThis => 'Изменить место этого раза';

  @override
  String get timeUndoThis => 'Отменить изменения этого раза';

  @override
  String timeRenamedFrom(String title) {
    return 'Только для этого раза; событие называется «$title»';
  }

  @override
  String get timeOnce => 'Один раз';

  @override
  String get timeRepeats => 'Повторяется';

  @override
  String get timeExtra => 'Другой раз';

  @override
  String get timeMoved => 'Перенесено';

  @override
  String get timeCancelled => 'Отменено';

  @override
  String get evNotesFromEvent => 'Как у события';

  @override
  String get apWorkspace => 'Рабочая область в широких окнах';

  @override
  String get apWorkspaceHint =>
      'Боковая панель и вкладки: экраны, задачи, разы, события и документы открываются во вкладках. Выкл.: один экран за раз.';

  @override
  String get wsOpenToSide => 'Открыть сбоку';

  @override
  String get wsMoveLeft => 'Переместить в левую панель';

  @override
  String get wsMoveRight => 'Переместить в правую панель';

  @override
  String get wsCloseOthers => 'Закрыть другие вкладки';

  @override
  String get wsQuickOpenHint =>
      'Перейти к вкладке, экрану, задаче, событию, документу или цели';

  @override
  String get wsQuickOpenNothing => 'Ничего не найдено';

  @override
  String get wsEventGone => 'Этого события больше нет.';

  @override
  String get stResults => 'Измеряемые задачи';

  @override
  String get stSyncAssistant => 'Синхронизация и помощник';

  @override
  String get apCardStyle => 'Карточки';

  @override
  String get apCardStyleHint =>
      'Как задачи, события и списки показывают свой цвет в обзоре и на ленте времени.';

  @override
  String get apCardSideBar => 'Полоса сбоку';

  @override
  String get apCardFilled => 'Заливка';

  @override
  String get calColours => 'Цвета';

  @override
  String get calColoursHint =>
      'Суббота и воскресенье в календарях и на ленте времени, а также заголовки дней на ленте.';

  @override
  String get calSaturday => 'Суббота';

  @override
  String get calSunday => 'Воскресенье';

  @override
  String get calDayHeaders => 'Заголовки дней на ленте времени';

  @override
  String get calDayHeadersHint =>
      'Как в теме. Сегодня, суббота и воскресенье сохраняют свои.';

  @override
  String get calColourNone => 'Нет (как в теме)';

  @override
  String get cpHex => 'Код hex';

  @override
  String get cpSample => 'сб 12 · вс 13';

  @override
  String get cpNone => 'Без цвета';

  @override
  String get cpUse => 'Выбрать';

  @override
  String get cpShade => 'Оттенок: насыщенность и яркость';

  @override
  String get cpHue => 'Тон';

  @override
  String get docNewMindmap => 'Новая интеллект-карта';

  @override
  String get docNewFlowchart => 'Новая блок-схема';

  @override
  String get docNewSketch => 'Новый набросок';

  @override
  String get docNewFlashcards => 'Новые карточки';

  @override
  String docComingSoon(String what) {
    return '$what: появится в следующей версии.';
  }

  @override
  String get tlShowGrid => 'Показать сеткой времени';

  @override
  String get tlShowList => 'Показать списком';

  @override
  String get tlSkipEmptyDays => 'Пропускать пустые дни';

  @override
  String get tlShowEveryDay => 'Показывать все дни';

  @override
  String get stLinkPreview => 'Связанный документ';

  @override
  String get stLinkPreviewHint =>
      'Нажатие на ссылку показывает начало документа; затем откройте его или читайте дальше';

  @override
  String get stLinkPreviewSheet => 'Внизу';

  @override
  String get stLinkPreviewPopup => 'Во всплывающем окне';

  @override
  String get docToolToggle => 'Сворачиваемый блок';

  @override
  String get docToggleOpen => 'Показать содержимое';

  @override
  String get docToggleClose => 'Скрыть содержимое';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $count строки',
      many: 'ещё $count строк',
      few: 'ещё $count строки',
      one: 'ещё 1 строка',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Задача';

  @override
  String get addKindEvent => 'Событие';

  @override
  String get addNewSubtask => 'Новая подзадача';

  @override
  String get addWhen => 'Когда';

  @override
  String get addStart => 'Начало';

  @override
  String get addEnd => 'Конец';

  @override
  String get addDue => 'Срок';

  @override
  String get addRepeat => 'Повтор';

  @override
  String get addFullPage => 'Открыть всю страницу';

  @override
  String get addTitleNeeded => 'Введите название.';

  @override
  String get addStartNeeded => 'Выберите, когда начало.';

  @override
  String addSavedNotAll(String why) {
    return 'Добавлено, но не полностью: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Выбрать в сетке времени';

  @override
  String get whenOnFields => 'Выбрать полями';

  @override
  String get gridSpansHint =>
      'Нажмите на свободное время, чтобы добавить его. Первое — его время; остальные — другие разы.';

  @override
  String get gridZoneFirst =>
      'Сетка использует часы этого устройства: сначала выберите часовой пояс устройства.';

  @override
  String spanRemove(String when) {
    return 'Убрать $when';
  }

  @override
  String get itemTimes => 'Его время';

  @override
  String get itemTimesGrid => 'Сетка';

  @override
  String get itemTimesList => 'Список';

  @override
  String get itemTimesNone => 'Пока ничего не запланировано.';

  @override
  String get calPinDocument => 'Закрепить здесь документ';

  @override
  String get calPickDocument => 'Какой документ закрепить?';

  @override
  String get calNoDocuments => 'Документов пока нет.';

  @override
  String pinToRead(String time) {
    return 'Прочитать, $time';
  }

  @override
  String get pinRemove => 'Открепить';

  @override
  String get pinOpen => 'Открыть документ';

  @override
  String get navArrange => 'Упорядочить меню';

  @override
  String get navArrangeSetting => 'Порядок и видимые пункты на этом устройстве';

  @override
  String get navArrangeTitle => 'Упорядочить меню';

  @override
  String get navArrangeHint =>
      'Перетащите за маркер, чтобы изменить порядок; снимите отметку, чтобы скрыть. Только на этом устройстве.';

  @override
  String navArrangeDrag(String name) {
    return 'Перетащить «$name»';
  }

  @override
  String get navArrangeAlways => 'Всегда виден';

  @override
  String get navArrangeReset => 'Как сначала';

  @override
  String get navArrangeDone => 'Готово';

  @override
  String get docNewFolder => 'Новая папка';

  @override
  String get docRenameFolder => 'Переименовать папку';

  @override
  String get docNotInFolder => 'Вне папок';

  @override
  String get docMoveToFolder => 'Переместить в папку…';

  @override
  String get docPickFolder => 'В какую папку?';

  @override
  String get docNoFolder => 'Без папки';

  @override
  String docFolderTrashed(String title) {
    return '«$title» перемещена в корзину вместе с документами.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count документа',
      many: '$count документов',
      few: '$count документа',
      one: '$count документ',
      zero: 'Пусто',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'В этой папке пока нет документов.';

  @override
  String get mmUndo => 'Отменить';

  @override
  String get mmRedo => 'Повторить';

  @override
  String get mmAddChild => 'Добавить дочерний';

  @override
  String get mmAddSibling => 'Добавить соседний';

  @override
  String get mmEdit => 'Изменить текст';

  @override
  String get mmDelete => 'Удалить';

  @override
  String get mmDeleteNodeOnly => 'Удалить узел, оставить дочерние';

  @override
  String get mmDuplicate => 'Дублировать ветку';

  @override
  String get mmPromote => 'На уровень выше';

  @override
  String get mmDemote => 'На уровень ниже';

  @override
  String get mmMoveUp => 'Вверх';

  @override
  String get mmMoveDown => 'Вниз';

  @override
  String get mmCollapse => 'Свернуть';

  @override
  String get mmExpand => 'Развернуть';

  @override
  String get mmExpandAll => 'Развернуть все';

  @override
  String get mmCollapseAll => 'Свернуть все';

  @override
  String get mmFocusBranch => 'Только эта ветка';

  @override
  String get mmShowWholeMap => 'Показать всю карту';

  @override
  String get mmFitToScreen => 'По размеру экрана';

  @override
  String get mmCenterRoot => 'Корень в центр';

  @override
  String get mmCenterSelected => 'Выбранное в центр';

  @override
  String get mmZoomIn => 'Увеличить';

  @override
  String get mmZoomOut => 'Уменьшить';

  @override
  String get mmLink => 'Связать с другим узлом';

  @override
  String get mmLinkHint => 'Коснитесь узла для связи';

  @override
  String get mmCancel => 'Отмена';

  @override
  String get mmDone => 'Готово';

  @override
  String get mmSearch => 'Поиск';

  @override
  String get mmSearchHint => 'Искать в тексте и заметках';

  @override
  String get mmNoResults => 'Ничего не найдено';

  @override
  String get mmLayout => 'Расположение';

  @override
  String get mmTheme => 'Тема';

  @override
  String get mmExportTitle => 'Экспорт';

  @override
  String get mmImportTitle => 'Импорт';

  @override
  String get mmProperties => 'Свойства';

  @override
  String get mmOutline => 'Структура';

  @override
  String get mmText => 'Текст';

  @override
  String get mmNotes => 'Заметки';

  @override
  String get mmTags => 'Теги';

  @override
  String get mmAddTag => 'Добавить тег';

  @override
  String get mmReferences => 'Ссылки на элементы';

  @override
  String get mmAddReference => 'Связать элемент';

  @override
  String get mmRelationships => 'Связи между узлами';

  @override
  String get mmRelationshipLabel => 'Подпись';

  @override
  String get mmRemoveRelationship => 'Удалить связь';

  @override
  String get mmReverseRelationship => 'Обратить направление';

  @override
  String get mmBackground => 'Заливка';

  @override
  String get mmTextColor => 'Цвет текста';

  @override
  String get mmShape => 'Форма';

  @override
  String get mmBorder => 'Граница';

  @override
  String get mmIcon => 'Значок';

  @override
  String get mmBold => 'Жирный';

  @override
  String get mmItalic => 'Курсив';

  @override
  String get mmAlignment => 'Выравнивание';

  @override
  String get mmClear => 'Очистить';

  @override
  String get mmNoSelection => 'Выберите узел, чтобы увидеть свойства';

  @override
  String get mmMore => 'Ещё';

  @override
  String get mmHiddenNodes => 'скрыто';

  @override
  String get mmMissingReference => 'Недоступно';

  @override
  String get mmMinimap => 'Миникарта';

  @override
  String get mmLayoutLeftToRight => 'Слева направо';

  @override
  String get mmLayoutRightToLeft => 'Справа налево';

  @override
  String get mmLayoutTopToBottom => 'Сверху вниз';

  @override
  String get mmLayoutBalanced => 'С двух сторон';

  @override
  String get mmLayoutRadial => 'Радиально';

  @override
  String get mmShapeRounded => 'Скруглённый';

  @override
  String get mmShapeRectangle => 'Прямоугольник';

  @override
  String get mmShapeEllipse => 'Эллипс';

  @override
  String get mmShapePill => 'Капсула';

  @override
  String get mmShapeUnderline => 'Подчёркивание';

  @override
  String get mmShapeNone => 'Без формы';

  @override
  String get mmBorderSolid => 'Сплошная';

  @override
  String get mmBorderDashed => 'Штриховая';

  @override
  String get mmBorderDotted => 'Пунктирная';

  @override
  String get mmBorderNone => 'Нет';

  @override
  String get mmAlignStart => 'Начало';

  @override
  String get mmAlignCenter => 'Центр';

  @override
  String get mmAlignEnd => 'Конец';

  @override
  String get mmExportPng => 'Экспорт в изображение (PNG)';

  @override
  String get mmExportPdf => 'Экспорт в PDF';

  @override
  String get mmExportSvg => 'Экспорт в SVG';

  @override
  String get mmExportOpml => 'Экспорт в структуру (OPML)';

  @override
  String get mmExportMarkdown => 'Экспорт в Markdown';

  @override
  String get mmExportFailed => 'Не удалось экспортировать интеллект-карту.';

  @override
  String get fcCanvasLabel => 'Холст блок-схемы';

  @override
  String get fcUndo => 'Отменить';

  @override
  String get fcRedo => 'Повторить';

  @override
  String get fcDelete => 'Удалить';

  @override
  String get fcDuplicate => 'Дублировать';

  @override
  String get fcCopy => 'Копировать';

  @override
  String get fcCut => 'Вырезать';

  @override
  String get fcPaste => 'Вставить';

  @override
  String get fcSelectAll => 'Выбрать всё';

  @override
  String get fcGroup => 'Сгруппировать';

  @override
  String get fcUngroup => 'Разгруппировать';

  @override
  String get fcEditText => 'Изменить текст';

  @override
  String get fcZoomIn => 'Увеличить';

  @override
  String get fcZoomOut => 'Уменьшить';

  @override
  String get fcFitToScreen => 'По размеру экрана';

  @override
  String get fcActualSize => 'Реальный размер';

  @override
  String get fcCenterOnSelection => 'Центрировать выделенное';

  @override
  String get fcSnapToGrid => 'Привязка к сетке';

  @override
  String get fcShowGrid => 'Показать сетку';

  @override
  String get fcPanTool => 'Инструмент «Рука»';

  @override
  String get fcSelectTool => 'Инструмент выбора';

  @override
  String get fcAddStep => 'Добавить шаг здесь';

  @override
  String get fcPalette => 'Фигуры';

  @override
  String get fcProperties => 'Свойства';

  @override
  String get fcText => 'Текст';

  @override
  String get fcNote => 'Заметка';

  @override
  String get fcType => 'Тип';

  @override
  String get fcShape => 'Форма';

  @override
  String get fcFillColor => 'Цвет заливки';

  @override
  String get fcLabel => 'Подпись';

  @override
  String get fcCondition => 'Условие';

  @override
  String get fcRoute => 'Соединитель';

  @override
  String get fcDirection => 'Стрелки';

  @override
  String get fcLineStyle => 'Линия';

  @override
  String get fcTitle => 'Название';

  @override
  String get fcNothingSelected => 'Ничего не выбрано';

  @override
  String get fcManySelected => 'Выбрано несколько элементов';

  @override
  String get fcDefaultColor => 'По умолчанию';

  @override
  String get fcTextColor => 'Цвет текста';

  @override
  String get fcLineColor => 'Цвет линии';

  @override
  String get fcBold => 'Жирный';

  @override
  String get fcItalic => 'Курсив';

  @override
  String get fcFontSize => 'Размер текста';

  @override
  String get fcTags => 'Теги (через запятую)';

  @override
  String get fcIcon => 'Значок';

  @override
  String get fcLineWidth => 'Толщина линии';

  @override
  String get fcResetRoute => 'Сбросить маршрут';

  @override
  String get fcWaypoints => 'Точки изгиба';

  @override
  String get fcLanes => 'Дорожки';

  @override
  String get fcAddLane => 'Добавить дорожку';

  @override
  String get fcLaneSize => 'Ширина дорожки';

  @override
  String get fcMoveEarlier => 'Переместить вверх';

  @override
  String get fcMoveLater => 'Переместить вниз';

  @override
  String get fcDeleteLane => 'Удалить дорожку';

  @override
  String get fcLaneOrientation => 'Направление дорожек';

  @override
  String get fcLaneRows => 'Строки';

  @override
  String get fcLaneColumns => 'Столбцы';

  @override
  String get fcProfile => 'Проверки';

  @override
  String get fcProfileBasic => 'Базовые';

  @override
  String get fcProfileProcess => 'Процесс';

  @override
  String get fcProfileStrict => 'Строгие';

  @override
  String get fcOpenSubprocess => 'Открыть подпроцесс';

  @override
  String get fcCreateSubprocess => 'Создать подпроцесс';

  @override
  String get fcAutoLayout => 'Автоматическая раскладка';

  @override
  String get fcLayoutTb => 'Сверху вниз';

  @override
  String get fcLayoutBt => 'Снизу вверх';

  @override
  String get fcLayoutLr => 'Слева направо';

  @override
  String get fcLayoutRl => 'Справа налево';

  @override
  String get fcApply => 'Применить';

  @override
  String get fcCancel => 'Отмена';

  @override
  String get fcSearch => 'Поиск';

  @override
  String get fcAllTypes => 'Все типы';

  @override
  String get fcNoMatches => 'Совпадений нет';

  @override
  String get fcPrevious => 'Назад';

  @override
  String get fcNext => 'Далее';

  @override
  String get fcSelectUpstream => 'Выбрать входящий путь';

  @override
  String get fcSelectDownstream => 'Выбрать исходящий путь';

  @override
  String get fcSelectConnected => 'Выбрать связанные';

  @override
  String get fcEditLabel => 'Изменить подпись';

  @override
  String get fcDiagnostics => 'Проверка схемы';

  @override
  String get fcNoProblems => 'Проблем не найдено.';

  @override
  String get fcMiniMap => 'Обзорная карта';

  @override
  String get fcTypeStart => 'Начало';

  @override
  String get fcTypeEnd => 'Конец';

  @override
  String get fcTypeProcess => 'Процесс';

  @override
  String get fcTypeDecision => 'Решение';

  @override
  String get fcTypeInput => 'Ввод';

  @override
  String get fcTypeOutput => 'Вывод';

  @override
  String get fcTypeDocument => 'Документ';

  @override
  String get fcTypeDatabase => 'База данных';

  @override
  String get fcTypeSubprocess => 'Подпроцесс';

  @override
  String get fcTypeConnector => 'Соединитель';

  @override
  String get fcTypeManualOperation => 'Ручная операция';

  @override
  String get fcTypeAnnotation => 'Примечание';

  @override
  String get fcExportPng => 'Экспорт в изображение (PNG)';

  @override
  String get fcExportJson => 'Экспорт в файл блок-схемы (JSON)';

  @override
  String get fcExportFailed => 'Не удалось экспортировать блок-схему.';

  @override
  String get skToolPen => 'Перо';

  @override
  String get skToolEraser => 'Ластик штрихов';

  @override
  String get skToolSelect => 'Выбор и преобразование';

  @override
  String get skToolPan => 'Перемещение';

  @override
  String get skToolShape => 'Фигура';

  @override
  String get skToolText => 'Текст';

  @override
  String get skToolSticky => 'Стикер';

  @override
  String get skToolFrame => 'Рамка';

  @override
  String get skToolConnector => 'Соединитель';

  @override
  String get skShapeRectangle => 'Прямоугольник';

  @override
  String get skShapeRoundedRectangle => 'Скруглённый прямоугольник';

  @override
  String get skShapeEllipse => 'Эллипс';

  @override
  String get skShapeTriangle => 'Треугольник';

  @override
  String get skShapePolygon => 'Многоугольник';

  @override
  String get skShapeLine => 'Линия';

  @override
  String get skShapeArrow => 'Стрелка';

  @override
  String get skShapeFreeform => 'Произвольная';

  @override
  String get skModeWhiteboard => 'Режим доски (переключить на эскиз)';

  @override
  String get skModeSketch => 'Режим эскиза (переключить на доску)';

  @override
  String skShapeTool(String kind) {
    return 'Фигура: $kind';
  }

  @override
  String get skInsertImage => 'Вставить изображение';

  @override
  String get skFrames => 'Рамки';

  @override
  String get skFrameSelection => 'Заключить выделенное в рамку';

  @override
  String get skAddToFrame => 'Добавить в выбранную рамку';

  @override
  String get skRemoveFromFrame => 'Убрать из рамки';

  @override
  String get skDeleteFrameWithContents => 'Удалить рамку с содержимым';

  @override
  String get skFillNone => 'Без заливки';

  @override
  String get skFillLight => 'Светлая заливка';

  @override
  String get skFillSolid => 'Сплошная заливка';

  @override
  String skFillTooltip(String fill) {
    return 'Заливка фигуры: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Сторон у многоугольника: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides сторон';
  }

  @override
  String get skRoutingStraight => 'Прямой';

  @override
  String get skRoutingOrthogonal => 'Ортогональный';

  @override
  String skRoutingTooltip(String name) {
    return 'Маршрут: $name';
  }

  @override
  String get skHeadNone => 'Нет';

  @override
  String get skHeadArrow => 'Стрелка';

  @override
  String get skHeadTriangle => 'Треугольник';

  @override
  String skHeadStartTooltip(String head) {
    return 'Начало: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Конец: $head';
  }

  @override
  String get skDashSolid => 'Сплошная';

  @override
  String get skDashDashed => 'Штриховая';

  @override
  String get skDashDotted => 'Пунктирная';

  @override
  String skDashTooltip(String dash) {
    return 'Линия: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Удалить промежуточные точки';

  @override
  String skFontSizeTooltip(String size) {
    return 'Размер шрифта: $size';
  }

  @override
  String get skBold => 'Жирный';

  @override
  String get skAlignStart => 'Начало';

  @override
  String get skAlignCenter => 'По центру';

  @override
  String get skAlignEnd => 'Конец';

  @override
  String skAlignTooltip(String align) {
    return 'Выравнивание: $align';
  }

  @override
  String get skStickyColor => 'Цвет стикера';

  @override
  String get skBrushPen => 'Перо';

  @override
  String get skBrushPencil => 'Карандаш';

  @override
  String get skBrushBasic => 'Базовая';

  @override
  String get skBrushHighlighter => 'Маркер';

  @override
  String skBrushTooltip(String type) {
    return 'Кисть: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Цвет #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Цвет #$hex, выбран';
  }

  @override
  String skBrushWidth(String width) {
    return 'Толщина $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Непрозрачность $percent %';
  }

  @override
  String get skUndo => 'Отменить';

  @override
  String get skRedo => 'Повторить';

  @override
  String get skDeleteSelection => 'Удалить выделенное';

  @override
  String get skDuplicate => 'Дублировать';

  @override
  String get skArrange => 'Порядок';

  @override
  String get skZToFront => 'На передний план';

  @override
  String get skZForward => 'Переместить вперёд';

  @override
  String get skZBackward => 'Переместить назад';

  @override
  String get skZToBack => 'На задний план';

  @override
  String get skAlignAndDistribute => 'Выровнять и распределить';

  @override
  String get skAlignLeft => 'По левому краю';

  @override
  String get skAlignCenterX => 'По центру по горизонтали';

  @override
  String get skAlignRight => 'По правому краю';

  @override
  String get skAlignTop => 'По верхнему краю';

  @override
  String get skAlignMiddle => 'По центру по вертикали';

  @override
  String get skAlignBottom => 'По нижнему краю';

  @override
  String get skDistributeH => 'Распределить по горизонтали';

  @override
  String get skDistributeV => 'Распределить по вертикали';

  @override
  String get skFitToContent => 'По размеру содержимого';

  @override
  String get skZoom100 => 'Масштаб 100 %';

  @override
  String get skLayers => 'Слои';

  @override
  String get skAddLayer => 'Добавить слой';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
      zero: 'Нет элементов',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Скрыть';

  @override
  String get skShowLayer => 'Показать';

  @override
  String get skLockLayer => 'Заблокировать';

  @override
  String get skUnlockLayer => 'Разблокировать';

  @override
  String get skUntitled => 'Эскиз без названия';

  @override
  String skLayerName(int number) {
    return 'Слой $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Рамка $number';
  }

  @override
  String get skLossyTitle => 'Некоторые изображения нельзя показать';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отсутствуют $count изображения',
      many: 'Отсутствуют $count изображений',
      few: 'Отсутствуют $count изображения',
      one: 'Отсутствует $count изображение',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повреждено $count изображения',
      many: 'Повреждено $count изображений',
      few: 'Повреждено $count изображения',
      one: 'Повреждено $count изображение',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first и $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Они сохраняются как есть (ссылки и повреждённые данные не меняются), поэтому ничего не теряется, но вместо них по-прежнему будут показаны заглушки.';
  }

  @override
  String get skLossyConfirm => 'Всё равно сохранить';

  @override
  String get skActiveLayerMissing => 'Активного слоя больше нет.';

  @override
  String skLayerLocked(String layer) {
    return 'Слой «$layer» заблокирован. Разблокируйте его или выберите другой слой для рисования.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Слой «$layer» скрыт. Покажите его или выберите другой слой для рисования.';
  }

  @override
  String get skSelectOneFrame =>
      'Выберите одну рамку вместе с элементами, которые нужно в неё добавить.';

  @override
  String get skElementLocked => 'Этот элемент заблокирован.';

  @override
  String get skImageMissing =>
      'Изображение отсутствует. Заглушка сохранена, ничего не удалено.';

  @override
  String get skImageDamaged =>
      'Изображение повреждено. Заглушка сохранена, ничего не удалено.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count конца соединителя прикреплены к отсутствующим объектам или к объектам, не принимающим соединители; они нарисованы в последней известной позиции и сохранены.',
      many:
          '$count концов соединителей прикреплены к отсутствующим объектам или к объектам, не принимающим соединители; они нарисованы в последней известной позиции и сохранены.',
      few:
          '$count конца соединителя прикреплены к отсутствующим объектам или к объектам, не принимающим соединители; они нарисованы в последней известной позиции и сохранены.',
      one:
          '$count конец соединителя прикреплён к отсутствующему объекту или к объекту, не принимающему соединители; он нарисован в последней известной позиции и сохранён.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count значения стиля соединителя не поддерживаются этой версией; показаны значения по умолчанию, а оригиналы сохраняются при записи.',
      many:
          '$count значений стиля соединителя не поддерживаются этой версией; показаны значения по умолчанию, а оригиналы сохраняются при записи.',
      few:
          '$count значения стиля соединителя не поддерживаются этой версией; показаны значения по умолчанию, а оригиналы сохраняются при записи.',
      one:
          '$count значение стиля соединителя не поддерживается этой версией; показано значение по умолчанию, а оригинал сохраняется при записи.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Этого элемента больше нет.';

  @override
  String get skRejAlreadyExists =>
      'Элемент с таким идентификатором уже существует.';

  @override
  String get skRejInsideGroup =>
      'Этот элемент находится в группе. Сначала разгруппируйте его.';

  @override
  String get skRejNotTopLevel =>
      'Это работает только для элементов вне группы.';

  @override
  String get skRejConnectorsTopLevel => 'Соединители нельзя помещать в группу.';

  @override
  String get skRejCannotAttach =>
      'Соединители можно прикреплять только к фигурам, тексту, стикерам и изображениям.';

  @override
  String get skRejInvalidAnchor =>
      'К этой точке нельзя прикрепить соединитель.';

  @override
  String get skRejNoGeometry => 'У этого элемента нет контура для работы.';

  @override
  String get skRejNotALine => 'Это работает только для прямых линий и стрелок.';

  @override
  String get skRejEndpointsCoincide =>
      'Два конца не могут находиться в одной точке.';

  @override
  String get skRejNotFinite => 'Это положение находится за пределами холста.';

  @override
  String get skRejWouldFlip => 'Фигуру нельзя сделать меньше нуля.';

  @override
  String get skRejRotatedNonUniform =>
      'Повёрнутые элементы можно изменять только пропорционально.';

  @override
  String get skRejFrameNotRotatable => 'Рамки нельзя поворачивать.';

  @override
  String get skRejNotAFrame => 'Для этого выберите рамку.';

  @override
  String get skRejFrameInFrame => 'Рамку нельзя поместить в другую рамку.';

  @override
  String get skRejAlreadyInFrame => 'Этот элемент уже в рамке.';

  @override
  String get skRejNotInFrame => 'Этот элемент не находится в рамке.';

  @override
  String get skRejFrameNeedsSize => 'Потяните, чтобы задать размер рамки.';

  @override
  String get skRejNothingSelected => 'Сначала что-нибудь выберите.';

  @override
  String get skRejNoExtent => 'У выделения нет размера.';

  @override
  String get skRejGroupNeedsTwo =>
      'Выберите минимум два элемента для группировки.';

  @override
  String get skRejDifferentLayers =>
      'Выбранные элементы находятся на разных слоях.';

  @override
  String get skRejNotAGroup => 'Это не группа.';

  @override
  String get skRejNothingToDuplicate => 'Нечего дублировать.';

  @override
  String get skRejAlignNeedsTwo =>
      'Выберите минимум два элемента для выравнивания.';

  @override
  String get skRejDistributeNeedsThree =>
      'Выберите минимум три элемента для распределения.';

  @override
  String get skRejLastLayer => 'Последний слой удалить нельзя.';

  @override
  String get skRejInvalid => 'Не удалось внести это изменение.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'Изображение весит $size МБ; предел — $limit МБ.';
  }

  @override
  String get skImportType =>
      'Этот файл не является изображением PNG, JPEG, WebP или GIF.';

  @override
  String get skImportHeader =>
      'Не удалось прочитать изображение; файл, возможно, повреждён.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'Изображение — $width x $height пикселей; предел — $limit пикселей на сторону.';
  }

  @override
  String get skPlaceholderMissing => 'Нет изображения';

  @override
  String get skPlaceholderDamaged => 'Изображение повреждено';

  @override
  String get skPlaceholderUnreadable => 'Изображение не читается';

  @override
  String skImageNotExported(String id) {
    return 'Не удалось отрисовать изображение ($id); вместо него нарисована заглушка.';
  }

  @override
  String get skCanvasLabel => 'Холст эскиза';

  @override
  String get skTextEditorLabel => 'Текст';

  @override
  String get skThisDeviceOnly => 'Только на этом устройстве';

  @override
  String get skNeedsUpdate =>
      'Этот эскиз сохранён более новой версией LifeFlow. Обновите LifeFlow, чтобы открыть его; он сохранён как есть.';

  @override
  String get skFileMissing =>
      'Файла этого эскиза нет на этом устройстве, или его нельзя прочитать.';

  @override
  String get skReasonAutosave => 'Сохранено автоматически';

  @override
  String get skNotSavedBanner =>
      'Не сохранено: некоторые изображения отсутствуют.';

  @override
  String get skExportPng => 'Экспорт в PNG';

  @override
  String get skExportSkch => 'Экспорт в файл Sketch';

  @override
  String get skExportSizeTitle => 'Выберите размер';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Слишком большой: больше $side px по стороне или $limit МБ пикселей';
  }

  @override
  String get skExportEmpty => 'Нечего экспортировать: набросок пуст.';

  @override
  String get skExportFailed => 'Не удалось выполнить экспорт.';

  @override
  String get skExportBigTitle => 'Большой файл';

  @override
  String skExportBigBody(int mb) {
    return 'Файл будет около $mb МБ. Он создаётся в памяти и может занять время. Продолжить?';
  }

  @override
  String get skExportContinue => 'Экспортировать';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Слишком большой для экспорта: около $mb МБ; максимум $limit МБ.';
  }

  @override
  String get dataPreparingExport => 'Подготовка экспорта…';

  @override
  String get dataReadingFile => 'Чтение файла…';

  @override
  String get dataRestoring => 'Восстановление…';

  @override
  String get dataExportBigTitle => 'Большой экспорт';

  @override
  String dataExportBigBody(int mb) {
    return 'Этот экспорт займёт около $mb МБ. Сначала он записывается на это устройство, затем копируется в выбранное место. Продолжить?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Этот экспорт займёт около $mb МБ — больше $limit МБ, которые принимает восстановление. Его можно сохранить, но эта версия не сможет его восстановить. Продолжить?';
  }

  @override
  String get syReviewSketch =>
      'Оба устройства изменили этот рисунок. Показан более новый; другой сохранён в истории наброска как копия при конфликте.';

  @override
  String get syFilesNoRoomTitle => 'На сервере нет места для рисунков';

  @override
  String get syFilesNoRoomBody =>
      'Хранилище сервера заполнено. Наброски остаются на этом устройстве и ждут; всё остальное синхронизируется. Наброски, удалённые навсегда, уходят с сервера через 30 дней, а тариф побольше даёт больше места.';

  @override
  String get syFilesUnreachableTitle => 'Рисунки ждут отправки';

  @override
  String get syFilesUnreachableBody =>
      'Не удалось связаться с файловым хранилищем сервера. Наброски остаются на этом устройстве и уйдут при следующей синхронизации; всё остальное синхронизировано.';

  @override
  String get syFilesFailedTitle => 'Сервер не принял рисунки';

  @override
  String get syFilesFailedBody =>
      'Возможно, он ещё не настроен для файлов. Наброски остаются на этом устройстве и ждут; всё остальное синхронизируется.';

  @override
  String syFilesRoom(String used) {
    return 'Рисунки на сервере: $used';
  }

  @override
  String get syFilesRoomHint => 'Бесплатный тариф вмещает всего 1 ГБ файлов.';

  @override
  String get syFilesRoomNearlyFull =>
      'Почти заполнено: бесплатный тариф вмещает всего 1 ГБ файлов. Удалите ненужные наброски, чтобы освободить место.';

  @override
  String get navGoals => 'Цели';

  @override
  String get navSettings => 'Настройки';

  @override
  String get navProfiles => 'Профили';

  @override
  String get habitsAdd => 'Добавить привычку';

  @override
  String get habitsNew => 'Новая привычка';

  @override
  String get habitsLoadError => 'Не удалось загрузить привычки.';

  @override
  String get habitsLoading => 'Загрузка привычек';

  @override
  String get habitsEmpty =>
      'Привычек пока нет. Добавьте её кнопкой «+» или откройте меню задачи и выберите «Привычка и цель…».';

  @override
  String get habitsNoRepeat => 'Без повтора';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Добавить измерение для «$title»';
  }

  @override
  String get resultsTitle => 'Задачи с измерением, которые вы отмечаете сами';

  @override
  String get resultsHint =>
      'Что сохраняется за каждый период. Периоды, которые закончатся после изменения, будут его учитывать; уже сохранённое не меняется.';

  @override
  String get resultsTarget => 'Оценивать по цели';

  @override
  String get resultsTargetHint => 'Достигнуто, не достигнуто или нет данных.';

  @override
  String get resultsTick => 'Учитывать отметку';

  @override
  String get resultsTickHint => 'Выполнено, если отмечено, иначе пропущено.';

  @override
  String get resultsCouldNotLoad => 'Не удалось загрузить эту настройку.';

  @override
  String get calNewAllDayEvent => 'Новое событие на весь день';

  @override
  String get apDragHandles => 'Ручки перетаскивания';

  @override
  String get apDragHandlesHint =>
      'В обзоре. Без них нажмите на строку и удерживайте, чтобы переместить её.';

  @override
  String get apAuto => 'Авто';

  @override
  String get apAlways => 'Всегда';

  @override
  String get apNever => 'Никогда';

  @override
  String get apFont => 'Шрифт';

  @override
  String get apFontSystem => 'Системный';

  @override
  String get apTextSize => 'Размер текста';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => 'Дополнительно к размеру текста на устройстве.';

  @override
  String get tpTitle => 'Задача';

  @override
  String get tpGone => 'Эта задача больше не существует.';

  @override
  String get tpFocus => 'Фокус';

  @override
  String get tpTrash => 'В корзину';

  @override
  String get tpRename => 'Переименовать';

  @override
  String tpUnder(Object title) {
    return 'Подзадача: $title';
  }

  @override
  String get tpList => 'Список';

  @override
  String get tpColour => 'Цвет';

  @override
  String get tpNotes => 'Заметки';

  @override
  String get tpNotesHint => 'Добавить заметки';

  @override
  String get tpSaveNotes => 'Сохранить заметки';

  @override
  String get tpPlan => 'План';

  @override
  String get tpSchedule => 'Расписание и напоминания';

  @override
  String get tpNotScheduled => 'Не запланировано';

  @override
  String get tpNotTracked => 'Не отслеживается';

  @override
  String get tpSubtasks => 'Подзадачи';

  @override
  String get sySync => 'Синхронизация';

  @override
  String get sySyncOff => 'Выключена · данные остаются на этом устройстве';

  @override
  String get syUpToDate => 'Синхронизировано';

  @override
  String syUpToDateAt(Object time) {
    return 'Синхронизировано $time';
  }

  @override
  String get syNotSyncedYet => 'Ещё не синхронизировано';

  @override
  String get sySyncing => 'Синхронизация…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изменения к отправке',
      many: '$count изменений к отправке',
      few: '$count изменения к отправке',
      one: '$count изменение к отправке',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Нет связи с сервером · попытка будет повторена';

  @override
  String get sySignedOut => 'Вы вышли · войдите для синхронизации';

  @override
  String get syUpdateNeeded =>
      'Обновите LifeFlow, чтобы синхронизация продолжилась';

  @override
  String get syKeyChanged =>
      'Настроено заново на другом устройстве · выключите и включите синхронизацию';

  @override
  String get syWorkspaceGone => 'Синхронизированная копия удалена';

  @override
  String get syNotYours =>
      'Этот аккаунт не может синхронизировать этот профиль';

  @override
  String get syFailed => 'Ошибка синхронизации · попытка будет повторена';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изменения для проверки',
      many: '$count изменений для проверки',
      few: '$count изменения для проверки',
      one: '$count изменение для проверки',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Синхронизировать этот профиль';

  @override
  String get sySyncThisProfileHint =>
      'Делает этот профиль одинаковым на ваших устройствах, где выполнен вход в этот аккаунт. Со сквозным шифрованием: сервер не может прочитать данные.';

  @override
  String get syNotAvailable =>
      'Синхронизация недоступна в этой сборке LifeFlow.';

  @override
  String get sySignInFirst =>
      'Войдите в аккаунт, чтобы синхронизировать этот профиль.';

  @override
  String get syLockedProfile =>
      'Вы вышли. Войдите снова, чтобы синхронизировать этот профиль.';

  @override
  String get syOpenProfiles => 'Открыть профили';

  @override
  String get sySyncNow => 'Синхронизировать сейчас';

  @override
  String get syWhenToSync => 'Когда синхронизировать';

  @override
  String get syAutomatic => 'Автоматически';

  @override
  String get syAutomaticHint =>
      'При открытии приложения, через несколько секунд после изменения и каждые несколько минут, пока оно открыто';

  @override
  String get syOnlySyncNow => 'Только по нажатию «Синхронизировать сейчас»';

  @override
  String get syOnlySyncNowHint =>
      'Ничего не отправляется и не принимается, пока вы не нажмёте';

  @override
  String get syUndoJoin => 'Отменить присоединение';

  @override
  String get syUndoJoinHint =>
      'Возвращает это устройство в состояние до присоединения. Уже отправленное остаётся на других устройствах.';

  @override
  String get syUndoJoinTitle => 'Отменить присоединение?';

  @override
  String get syUndoJoinBody =>
      'Устройство вернётся к данным, которые были до присоединения, а синхронизация выключится. Уже отправленное остаётся на других устройствах.';

  @override
  String get syUndo => 'Отменить';

  @override
  String get syUndone => 'Устройство возвращено в состояние до присоединения.';

  @override
  String get syTurnOffTitle => 'Выключить синхронизацию?';

  @override
  String get syTurnOffBody =>
      'Это устройство перестанет синхронизировать этот профиль. Его данные останутся здесь, а на других устройствах сохранятся их копии.';

  @override
  String get syTurnOff => 'Выключить';

  @override
  String get syTurnedOff =>
      'Синхронизация выключена. Данные остаются на этом устройстве.';

  @override
  String get syDeleteServer => 'Удалить мои данные с сервера';

  @override
  String get syDeleteServerHint =>
      'Удаляет синхронизированную копию. Данные на этом устройстве остаются.';

  @override
  String get syDeleteServerTitle => 'Удалить ваши данные с сервера?';

  @override
  String get syDeleteServerBody =>
      'Зашифрованная копия на сервере будет удалена, а синхронизация выключится. Это устройство сохранит свои данные. Другие устройства сохранят свои, но больше не смогут синхронизироваться.';

  @override
  String get syDelete => 'Удалить';

  @override
  String get syDeleted => 'Ваши данные удалены с сервера.';

  @override
  String get syUpdateTitle => 'Обновите LifeFlow';

  @override
  String get syUpdateBody =>
      'Другое устройство использует более новую версию LifeFlow. Это устройство по-прежнему отправляет свои изменения, но не сможет принимать новые, пока вы не обновите приложение.';

  @override
  String get syKeyChangedTitle => 'Синхронизация настроена заново';

  @override
  String get syKeyChangedBody =>
      'Другое устройство заново настроило синхронизацию с новым ключом. Выключите синхронизацию здесь, затем включите её с новым ключом восстановления или парольной фразой.';

  @override
  String get syWorkspaceGoneTitle => 'Синхронизированная копия удалена';

  @override
  String get syWorkspaceGoneBody =>
      'Синхронизированная копия этого профиля удалена с сервера. Выключите синхронизацию здесь. Если включить её снова, будет создана новая копия.';

  @override
  String get syReviewsTitle => 'Изменения для проверки';

  @override
  String get syNoReviews => 'Проверять нечего.';

  @override
  String get syReviewChanged =>
      'Изменено на двух устройствах. Сохранено более новое изменение.';

  @override
  String get syReviewDeleted =>
      'Удалено на одном устройстве и изменено на другом. Элемент в корзине вместе с правками: восстановите его из корзины, чтобы вернуть.';

  @override
  String get syReviewUnreadable =>
      'Изменение, которое эта версия LifeFlow не может прочитать.';

  @override
  String get syKeptValue => 'Сохранено';

  @override
  String get syOtherValue => 'Другое изменение';

  @override
  String get syEmptyValue => '(пусто)';

  @override
  String get syKeepThis => 'Оставить это';

  @override
  String get syTakeOther => 'Взять другое';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Задача',
        'event': 'Событие',
        'taskList': 'Список',
        'calendar': 'Календарь',
        'schedule': 'Расписание',
        'reminder': 'Напоминание',
        'exception': 'Изменение одного вхождения',
        'goal': 'Цель',
        'milestone': 'Этап',
        'goalLink': 'Связь с целью',
        'focusSession': 'Сессия фокуса',
        'periodResult': 'Результат привычки',
        'workspaceSettings': 'Настройки',
        'document': 'Документ',
        'documentRevision': 'Версия документа',
        'documentLink': 'Ссылка на документ',
        'aiSession': 'Сессия ассистента',
        'aiMessage': 'Сообщение ассистента',
        'aiProposal': 'Предложение ассистента',
        'sketch': 'Набросок',
        'other': 'Элемент',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Включить синхронизацию';

  @override
  String get syChecking => 'Проверка аккаунта…';

  @override
  String get syTryAgain => 'Повторить';

  @override
  String get syProtectTitle => 'Как защитить ваши данные?';

  @override
  String get syProtectBody =>
      'Данные шифруются на этом устройстве перед отправкой. Чтобы открыть их на другом устройстве, нужен один из этих вариантов. Если его потерять, синхронизированную копию не откроет никто, даже мы.';

  @override
  String get syUseRecoveryKey => 'Ключ восстановления (рекомендуется)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 слова, созданные для вас. Запишите их или сохраните.';

  @override
  String get syUsePassphrase => 'Парольная фраза';

  @override
  String get syUsePassphraseHint =>
      'Длинная фраза на ваш выбор, не короче 12 символов.';

  @override
  String get syYourRecoveryKey => 'Ваш ключ восстановления';

  @override
  String get syRecoveryKeyBody =>
      'Запишите эти 24 слова по порядку или сохраните их в файл и храните в надёжном месте. Они понадобятся для синхронизации другого устройства.';

  @override
  String get syRecoveryKeyQr => 'QR-код ключа восстановления';

  @override
  String get sySaveToFile => 'Сохранить в файл';

  @override
  String get sySaved => 'Сохранено.';

  @override
  String get syRecoveryKeyFileHeader =>
      'Ключ восстановления LifeFlow. Храните его в безопасности: любой, у кого он есть и кто имеет доступ к вашему аккаунту, сможет прочитать синхронизированные данные.';

  @override
  String get syNext => 'Далее';

  @override
  String get syBack => 'Назад';

  @override
  String get syConfirmKeyTitle => 'Подтвердите ключ восстановления';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Введите слова $first и $second вашего ключа восстановления.';
  }

  @override
  String syWordN(int n) {
    return 'Слово $n';
  }

  @override
  String get syTurnOn => 'Включить синхронизацию';

  @override
  String get syChoosePassphrase => 'Выберите парольную фразу';

  @override
  String get syPassphrase => 'Парольная фраза';

  @override
  String get syRepeatPassphrase => 'Повторите парольную фразу';

  @override
  String get syPassphraseHint =>
      'Не менее 12 символов. Несколько не связанных между собой слов легко запомнить и трудно угадать.';

  @override
  String get syPassphrasesDiffer => 'Парольные фразы не совпадают.';

  @override
  String get syJoinTitle => 'Подключение к синхронизированным данным';

  @override
  String get syJoinBody =>
      'Этот аккаунт уже синхронизируется с другого устройства. Разблокируйте его данные:';

  @override
  String get syRecoveryKey => 'Ключ восстановления';

  @override
  String get syRecoveryKeyHint => '24 слова через пробел';

  @override
  String get syJoinWhat => 'А данные, которые уже есть на этом устройстве?';

  @override
  String get syJoinMerge =>
      'Добавить их к синхронизированным данным (рекомендуется)';

  @override
  String get syJoinMergeHint =>
      'Сохраняются оба набора: данные этого устройства и данные аккаунта.';

  @override
  String get syJoinReplace => 'Использовать только синхронизированные данные';

  @override
  String get syJoinReplaceHint =>
      'Данные этого устройства сначала сохраняются в файл, затем заменяются. Это можно отменить.';

  @override
  String get syJoin => 'Подключиться';

  @override
  String get syTurnedOn => 'Синхронизация включена.';

  @override
  String get syJoined =>
      'Теперь это устройство синхронизируется с вашим аккаунтом.';

  @override
  String get syExportSaved =>
      'Прежние данные этого устройства сохранены в файл.';

  @override
  String get syExportNotSaved =>
      'Прежние данные этого устройства не удалось сохранить в файл. Присоединение всё равно можно отменить.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Нет связи с сервером. Проверьте подключение и повторите попытку.',
        'signedOut': 'Вы вышли из аккаунта. Войдите снова в разделе «Профили».',
        'notYours': 'Этот аккаунт не может синхронизировать этот профиль.',
        'recoveryKeyNotConfirmed':
            'Слова не совпадают. Проверьте слова на этих позициях.',
        'recoveryKeyInvalid': 'Это недействительный ключ восстановления.',
        'wrongRecoveryKey':
            'Этот ключ восстановления не открывает данные аккаунта.',
        'wrongPassphrase': 'Эта парольная фраза не открывает данные аккаунта.',
        'passphraseTooShort': 'Нужно не менее 12 символов.',
        'passphraseTooCommon':
            'Эта парольная фраза слишком распространена. Выберите другую.',
        'alreadyOn': 'Синхронизация уже включена.',
        'notOn': 'Синхронизация выключена.',
        'nothingToUndo': 'Отменять нечего.',
        'reviewGone': 'Это уже закрыто, или элемента больше нет.',
        'other': 'Что-то пошло не так. Повторите попытку.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Пространства';

  @override
  String get spPersonal => 'Личное';

  @override
  String get spNewSpace => 'Новое пространство…';

  @override
  String get spJoinSpace => 'Присоединиться по коду…';

  @override
  String spChooseSpace(String name) {
    return 'Пространства: $name';
  }

  @override
  String get spUnnamed => 'Общее пространство';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Владелец',
        'editor': 'Редактор',
        'viewer': 'Наблюдатель',
        'other': 'Участник',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n человека',
      many: '$n человек',
      few: '$n человека',
      one: '$n человек',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Только просмотр';

  @override
  String get spLeftCopy =>
      'Копия только для чтения: вы больше не участвуете в этом пространстве';

  @override
  String get spLeftExport =>
      'Вы больше не участвуете в этом пространстве. Экспортируйте копию, затем удалите её.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Сведения о пространстве';
  }

  @override
  String get spSpaceName => 'Название пространства';

  @override
  String get spCreate => 'Создать';

  @override
  String get spCreated =>
      'Пространство готово. Пригласите участников в его сведениях.';

  @override
  String get spJoinTitle => 'Присоединиться к пространству';

  @override
  String get spJoinHint => 'Полученный код или ссылка lifeflow://join/';

  @override
  String get spJoinNameHint =>
      'Как вас будут знать другие участники пространства';

  @override
  String get spJoinNameNeeded =>
      'Введите имя: по нему вас будут знать другие участники пространства.';

  @override
  String get spLook => 'Посмотреть';

  @override
  String spInvitedAs(String role) {
    return 'Вас приглашают как: $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Владелец впустит вас после запроса. До этого вы ничего не увидите в пространстве.';

  @override
  String get spJoinAtOnceNote =>
      'Вы попадёте в пространство сразу после присоединения.';

  @override
  String get spRulesTitle => 'Правила пространства';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Если вы выйдете или вас удалят, пространство исчезнет с ваших устройств.',
        'disappearWithExport':
            'Если вы выйдете или вас удалят, можно будет сначала экспортировать копию; затем пространство исчезнет с ваших устройств.',
        'keepReadOnly':
            'Если вы выйдете или вас удалят, у вас останется копия содержимого только для чтения.',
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
        'ownerOnly': 'Экспортировать пространство может только владелец.',
        'everyMember': 'Экспортировать пространство может любой участник.',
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
        'approve': 'Владелец подтверждает, кто присоединяется.',
        'joinAtOnce': 'Люди присоединяются сразу по коду.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow соблюдает эти правила, но любой участник пространства, пока он в нём, может прочитать всё, а также сделать снимки экрана или скопировать данные вручную.';

  @override
  String get spJoin => 'Присоединиться';

  @override
  String get spAskedToJoin => 'Запрос отправлен. Владелец должен вас впустить.';

  @override
  String get spJoined => 'Вы в пространстве.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Сначала войдите в аккаунт («Профили»).',
        'syncOff':
            'Сначала включите синхронизацию («Настройки» → «Синхронизация»): она хранит ключи ваших пространств.',
        'offline':
            'Нет связи с сервером. Проверьте подключение и повторите попытку.',
        'notAllowed': 'Ваша роль в этом пространстве не позволяет это сделать.',
        'noSuchInvitation':
            'Код недействителен: он уже использован, отменён или истёк.',
        'alreadyMember': 'Вы уже в этом пространстве.',
        'spaceFull': 'В этом пространстве уже 10 участников.',
        'tooManySpaces': 'Вы уже состоите в 10 пространствах.',
        'ownerMustHandOver':
            'Прежде чем выйти, назначьте владельцем другого участника.',
        'changedSinceShown':
            'С момента просмотра что-то изменилось. Посмотрите ещё раз.',
        'cannotMove': 'Это нельзя переместить.',
        'exportNotAllowed':
            'Правило экспорта пространства не позволяет вам его экспортировать.',
        'other': 'Что-то пошло не так. Повторите попытку.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Сведения о пространстве';

  @override
  String get spRename => 'Переименовать пространство';

  @override
  String get spYourName => 'Ваше имя в этом пространстве';

  @override
  String get spYourNameHint => 'Показывается другим участникам';

  @override
  String get spMembers => 'Участники';

  @override
  String get spWaiting => 'Просят присоединиться';

  @override
  String get spApprove => 'Впустить';

  @override
  String get spTurnDown => 'Отклонить';

  @override
  String get spRemove => 'Удалить из пространства';

  @override
  String spRemoveConfirm(String name) {
    return 'Удалить участника $name? Он больше не сможет открыть пространство; что останется на его устройствах, определяет правило выхода из пространства.';
  }

  @override
  String spMakeRole(String role) {
    return 'Назначить: $role';
  }

  @override
  String get spHandOver => 'Сделать владельцем';

  @override
  String spHandOverConfirm(String name) {
    return 'Сделать $name владельцем? Вы станете редактором.';
  }

  @override
  String spYou(String name) {
    return '$name (вы)';
  }

  @override
  String get spSomeone => 'Участник';

  @override
  String spMemberActions(String name) {
    return 'Действия для $name';
  }

  @override
  String get spInvite => 'Пригласить';

  @override
  String get spInviteRole => 'Роль';

  @override
  String get spInviteKind => 'Как присоединяется';

  @override
  String get spInviteApprove => 'Я подтверждаю, кто присоединяется';

  @override
  String get spInviteAtOnce => 'Присоединяется сразу';

  @override
  String get spInviteAtOnceWarning =>
      'Любой, кто получит этот код до его использования, сможет присоединиться. Отправляйте его только нужному человеку.';

  @override
  String get spInviteMake => 'Создать приглашение';

  @override
  String get spInviteReady => 'Отправьте это человеку в любом мессенджере';

  @override
  String get spInviteCode => 'Код';

  @override
  String get spInviteLink => 'Ссылка';

  @override
  String get spCopy => 'Копировать';

  @override
  String get spCopied => 'Скопировано.';

  @override
  String get spInviteQr => 'QR-код приглашения';

  @override
  String get spInviteOnce => 'Для одного человека, действует 7 дней.';

  @override
  String get spOpenInvitations => 'Открытые приглашения';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · до $date';
  }

  @override
  String get spCancelInvitation => 'Отменить приглашение';

  @override
  String get spRules => 'Правила';

  @override
  String get spRuleLeave => 'Когда участник выходит';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'Пространство исчезает',
        'disappearWithExport': 'Можно сначала экспортировать',
        'keepReadOnly': 'Остаётся копия только для чтения',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Кто может экспортировать';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Только владелец',
        'everyMember': 'Любой участник',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Приглашения по умолчанию';

  @override
  String spRulesChanged(String name) {
    return 'Владелец изменил правила пространства «$name».';
  }

  @override
  String get spGotIt => 'Понятно';

  @override
  String get spExport => 'Экспортировать копию';

  @override
  String get spExported => 'Сохранено.';

  @override
  String get spLeave => 'Выйти из пространства';

  @override
  String spLeaveConfirm(String name) {
    return 'Выйти из «$name»?';
  }

  @override
  String get spDelete => 'Удалить пространство для всех';

  @override
  String spDeleteConfirm(String name) {
    return 'Удалить «$name» для всех? Никто больше не сможет его открыть.';
  }

  @override
  String get spForget => 'Удалить эту копию';

  @override
  String get spMoveTo => 'Переместить в пространство…';

  @override
  String get spMoveOut => 'Переместить в «Личное»…';

  @override
  String get spPickSpace => 'В какое пространство переместить?';

  @override
  String spMoveTitle(String name) {
    return 'Переместить в «$name»?';
  }

  @override
  String spMoveBody(String name) {
    return 'Все участники «$name» увидят:';
  }

  @override
  String get spMoveOutBody =>
      'Элемент покинет пространство: для остальных это равносильно удалению. Перемещается:';

  @override
  String get spMoveNotes => 'Заметки';

  @override
  String get spMoveDates => 'Даты и повторы';

  @override
  String spMoveMore(int n) {
    return 'и ещё $n';
  }

  @override
  String get spMoveStays => 'Напоминания и отслеживание остаются у вас.';

  @override
  String get spMove => 'Переместить';

  @override
  String get spMoved => 'Перемещено.';

  @override
  String spCannotMove(String reason) {
    return 'Это нельзя переместить: $reason';
  }

  @override
  String get spAssignedTo => 'Исполнитель';

  @override
  String get spNobody => 'Никто';

  @override
  String get spAssignedToMe => 'Назначено мне';

  @override
  String spChangedBy(String name, String time) {
    return 'Изменено: $name, $time';
  }

  @override
  String get spSpaceDetails => 'Сведения';

  @override
  String get spNoSpaces => 'Пространства недоступны в этой сборке.';

  @override
  String get spSyncNow => 'Синхронизировать сейчас';

  @override
  String get navDocuments => 'Документы';

  @override
  String get docNew => 'Новый документ';

  @override
  String get docNewSub => 'Новый поддокумент';

  @override
  String get docTitleLabel => 'Название';

  @override
  String get docUntitled => 'Без названия';

  @override
  String get docSearchHint => 'Поиск по документам и задачам';

  @override
  String get docEmpty =>
      'Документов пока нет. Добавьте документ кнопкой «+», затем введите в нём [[, чтобы сослаться на другой.';

  @override
  String get docTrash => 'Корзина';

  @override
  String get docTrashEmpty => 'Корзина пуста.';

  @override
  String get docLoading => 'Загрузка документов';

  @override
  String get docCouldNotLoad => 'Не удалось загрузить документы.';

  @override
  String docNoResults(String query) {
    return 'По запросу «$query» ничего не найдено.';
  }

  @override
  String get docResultsDocuments => 'Документы';

  @override
  String get docResultsTasks => 'Задачи';

  @override
  String get docMoveUnder => 'Переместить внутрь…';

  @override
  String get docPickParent => 'Переместить внутрь';

  @override
  String get docTopLevel => 'На верхний уровень';

  @override
  String get docHistory => 'История';

  @override
  String get docLinkItem => 'Связать с задачей или целью…';

  @override
  String get docSaved => 'Сохранено';

  @override
  String get docSaving => 'Сохранение…';

  @override
  String get docUnsaved => 'Ещё не сохранено';

  @override
  String get docViewOnly => 'Только просмотр';

  @override
  String get docTitleEdit => 'Изменить название';

  @override
  String get docTitleDone => 'Готово';

  @override
  String get docStopReading => 'Остановить чтение вслух';

  @override
  String get docLinksMenu => 'Обратные ссылки и связанные элементы';

  @override
  String get docInTrash =>
      'Этот документ в корзине. Восстановите его, чтобы изменить.';

  @override
  String get docUnreadable =>
      'Этот документ нельзя показать: он создан более новой версией LifeFlow или повреждён. В его истории может быть версия, которая открывается.';

  @override
  String get docGone => 'Этого документа больше нет.';

  @override
  String get docBacklinks => 'Обратные ссылки';

  @override
  String get docNoBacklinks => 'Ссылок на этот документ пока нет.';

  @override
  String get docLinked => 'Связано';

  @override
  String get docNoLinked => 'Не связано с задачей, событием или целью.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks обратной ссылки',
      many: '$backlinks обратных ссылок',
      few: '$backlinks обратные ссылки',
      one: '$backlinks обратная ссылка',
      zero: 'Нет обратных ссылок',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked связано',
      many: '$linked связано',
      few: '$linked связано',
      one: '$linked связан',
      zero: 'ничего не связано',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Отвязать';

  @override
  String docRevision(int version) {
    return 'Версия $version';
  }

  @override
  String get docReasonSave => 'Сохранено';

  @override
  String get docReasonConflict => 'Сохранено при изменении на двух устройствах';

  @override
  String get docReasonRestore => 'Восстановлена прежняя версия';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'вы';

  @override
  String docOnDevice(String who, String device) {
    return '$who, устройство: $device';
  }

  @override
  String get docRestoreVersion => 'Восстановить эту версию';

  @override
  String get docRestored => 'Восстановлено как новая версия.';

  @override
  String get docVersionUnreadable => 'Эту версию нельзя показать.';

  @override
  String get docLinkPickerTitle => 'Ссылка на документ';

  @override
  String get docLinkPickerHint => 'Найти документ';

  @override
  String docCreateNamed(String title) {
    return 'Создать «$title»';
  }

  @override
  String docLinkInTrash(String title) {
    return '«$title» в корзине. Восстановите его, чтобы открыть.';
  }

  @override
  String get docLinkMissing => 'Эта ссылка ведёт на документ, которого нет.';

  @override
  String docLinkCopied(String url) {
    return 'Скопирован адрес $url';
  }

  @override
  String get docAttach => 'Прикрепить файл';

  @override
  String docFileTooLarge(String size) {
    return 'Этот файл больше $size.';
  }

  @override
  String get docFileNotKept => 'Не удалось сохранить файл.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'На другом устройстве · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Нельзя прочитать · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Сохранить копию';

  @override
  String docFileSaved(String name) {
    return 'Копия $name сохранена.';
  }

  @override
  String docTrashed(String title) {
    return '«$title» и его поддокументы в корзине.';
  }

  @override
  String get docItemDocuments => 'Документы';

  @override
  String get docPickItemTitle => 'Связать с задачей или целью';

  @override
  String get docPickItemHint => 'Найти задачу';

  @override
  String get docGoalsHeader => 'Цели';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Задача',
        'event': 'Событие',
        'goal': 'Цель',
        'other': 'Элемент',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Больше не существует';

  @override
  String get docItemTrashed => 'В корзине';

  @override
  String get docItemDone => 'Выполнено';

  @override
  String get docItemCancelled => 'Отменено';

  @override
  String get docPlaceholder =>
      'Пишите здесь. Введите [[, чтобы сослаться на документ.';

  @override
  String get docToolParagraph => 'Текст';

  @override
  String get docToolHeading1 => 'Заголовок 1';

  @override
  String get docToolHeading2 => 'Заголовок 2';

  @override
  String get docToolHeading3 => 'Заголовок 3';

  @override
  String get docToolBullet => 'Маркированный список';

  @override
  String get docToolNumbered => 'Нумерованный список';

  @override
  String get docToolTodo => 'Список дел';

  @override
  String get docToolQuote => 'Цитата';

  @override
  String get docToolCode => 'Блок кода';

  @override
  String get docToolBold => 'Полужирный';

  @override
  String get docToolItalic => 'Курсив';

  @override
  String get docToolUnderline => 'Подчёркнутый';

  @override
  String get docToolStrike => 'Зачёркнутый';

  @override
  String get docToolInlineCode => 'Код';

  @override
  String get docToolLink => 'Ссылка на документ';

  @override
  String get docToolIndent => 'Увеличить отступ';

  @override
  String get docToolOutdent => 'Уменьшить отступ';

  @override
  String get docToolUndo => 'Отменить';

  @override
  String get docToolRedo => 'Повторить';

  @override
  String get docChangedElsewhere =>
      'Пока вы писали, этот документ изменился и на другом устройстве. Обе версии есть в истории.';

  @override
  String get docOpenAgain => 'Открыть снова';

  @override
  String pdfOpen(String name) {
    return 'Открыть $name';
  }

  @override
  String get pdfFind => 'Поиск в PDF';

  @override
  String get pdfFindHint => 'Найти';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index из $count';
  }

  @override
  String get pdfNoMatches => 'Совпадений нет';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count совпадения',
      many: '$count совпадений',
      few: '$count совпадения',
      one: '$count совпадение',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Поиск…';

  @override
  String get pdfPreviousMatch => 'Предыдущее совпадение';

  @override
  String get pdfNextMatch => 'Следующее совпадение';

  @override
  String get pdfCloseFind => 'Закрыть поиск';

  @override
  String get pdfZoomIn => 'Увеличить';

  @override
  String get pdfZoomOut => 'Уменьшить';

  @override
  String get pdfPreviousPage => 'Предыдущая страница';

  @override
  String get pdfNextPage => 'Следующая страница';

  @override
  String pdfPageOf(int page, int count) {
    return 'Страница $page из $count';
  }

  @override
  String get pdfCopy => 'Копировать выделенный текст';

  @override
  String get pdfCopied => 'Выделенный текст скопирован.';

  @override
  String get pdfCopyNotAllowed => 'Этот PDF не позволяет копировать текст.';

  @override
  String get pdfPasswordTitle => 'Пароль';

  @override
  String pdfPasswordPrompt(String name) {
    return 'Файл «$name» защищён паролем.';
  }

  @override
  String get pdfPasswordWrong => 'Неверный пароль. Повторите попытку.';

  @override
  String get pdfPasswordOpen => 'Открыть';

  @override
  String get pdfNeedsPassword => 'Этот PDF открывается только с паролем.';

  @override
  String get pdfCannotOpen =>
      'Не удалось открыть этот PDF. Возможно, он повреждён.';

  @override
  String get pdfTryAgain => 'Повторить';

  @override
  String get docResultsFiles => 'В PDF-файлах';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, стр. $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'В «$title»';
  }

  @override
  String get docReadAloud => 'Читать вслух';

  @override
  String get ttsPlay => 'Читать';

  @override
  String get ttsPause => 'Пауза';

  @override
  String get ttsClose => 'Остановить чтение';

  @override
  String get ttsPrevious => 'Предыдущее предложение';

  @override
  String get ttsNext => 'Следующее предложение';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Предложение $n из $count';
  }

  @override
  String get ttsSpeed => 'Скорость';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Голос';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'вьетнамского',
        'en': 'английского',
        'other': 'нужного',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'На этом устройстве нет $language голоса. Можно выбрать другой голос.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Чтобы добавить: «Параметры» Windows → «Время и язык» → «Речь» → «Добавить голоса».';

  @override
  String get ttsAddVoiceAndroid =>
      'Чтобы добавить: «Настройки» Android → «Синтез речи», затем установите голосовые данные движка синтеза речи (например, «Службы распознавания и синтеза речи» от Google).';

  @override
  String get ttsNoVoices => 'На этом устройстве нет голосов для чтения вслух.';

  @override
  String get ttsNothingToRead => 'В этом документе нет текста для чтения.';

  @override
  String get ttsCouldNotRead =>
      'Голос остановился: не удалось прочитать это предложение.';

  @override
  String get ttsLoading => 'Поиск голосов…';

  @override
  String get aiAssistant => 'Ассистент';

  @override
  String get aiPlanMyDay => 'Спланировать день';

  @override
  String get aiFixConflicts => 'Устранить конфликты';

  @override
  String get aiPlanThisDay => 'Спланировать этот день с ассистентом';

  @override
  String get aiAskAssistant => 'Спросить ассистента';

  @override
  String aiDayLabel(String date) {
    return 'День: $date';
  }

  @override
  String get aiChangeDay => 'Изменить день';

  @override
  String get aiYourNote => 'Хотите что-то добавить? (необязательно)';

  @override
  String get aiWorking => 'Ассистент работает…';

  @override
  String get aiStop => 'Остановить';

  @override
  String get aiApprove => 'Подтвердить';

  @override
  String get aiApproveAll => 'Подтвердить все';

  @override
  String get aiDismiss => 'Отклонить';

  @override
  String get aiRegenerate => 'Создать заново';

  @override
  String get aiStatusProposed => 'Предложено';

  @override
  String get aiStatusApplied => 'Применено';

  @override
  String get aiStatusStale => 'Устарело: с тех пор что-то изменилось';

  @override
  String get aiStatusFailed => 'Не удалось применить';

  @override
  String get aiStatusDismissed => 'Отклонено';

  @override
  String get aiNothingChangesUntil =>
      'Ничего не изменится, пока вы не подтвердите.';

  @override
  String get aiNothingToPlan =>
      'На этот день нет открытых задач без времени для планирования.';

  @override
  String get aiNoConflicts => 'В этот день конфликтов нет.';

  @override
  String get aiNothingPlaced => 'Ассистент ничего не разместил.';

  @override
  String get aiDeclinedNoEngine =>
      'Сначала настройте модель: «Настройки» → «Ассистент».';

  @override
  String get aiDeclinedPrivacy =>
      'Ни одной разрешённой вами модели нельзя передавать эти данные, поэтому ничего не отправлено.';

  @override
  String get aiDeclinedSpace =>
      'Ассистент работает только в вашем личном пространстве.';

  @override
  String get aiFailNotReady =>
      'Модель не готова. Проверьте «Настройки» → «Ассистент».';

  @override
  String get aiFailUnauthorized => 'Провайдер отклонил ключ.';

  @override
  String get aiFailRateLimited =>
      'Провайдер просит подождать. Повторите позже.';

  @override
  String get aiFailNetwork => 'Нет связи с провайдером.';

  @override
  String get aiFailCap =>
      'Это превысило бы ваш месячный лимит токенов, поэтому запрос не отправлен.';

  @override
  String get aiFailRefused => 'Модель отказалась отвечать.';

  @override
  String get aiFailMalformed =>
      'Не удалось прочитать ответ модели. Повторите попытку.';

  @override
  String get aiFailStopped => 'Остановлено.';

  @override
  String aiFailOther(String reason) {
    return 'Что-то пошло не так: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'В этот день нет места для: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'На этом устройстве · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Облако · $model';
  }

  @override
  String get aiConsentTitle => 'Отправить облачной модели?';

  @override
  String get aiConsentBody =>
      'Эти элементы приватные. Они будут отправлены облачной модели только с вашего согласия и только для этого запроса.';

  @override
  String get aiConsentWaiting => 'Ожидается ваше согласие';

  @override
  String get aiConsentLeftOut => 'Не отправляется никогда (запрещено)';

  @override
  String get aiConsentSend => 'Отправить';

  @override
  String get aiConsentWithout => 'Отправить без них';

  @override
  String get aiClassPublic => 'Открытое';

  @override
  String get aiClassPersonal => 'Личное';

  @override
  String get aiClassConfidential => 'Приватное';

  @override
  String get aiClassRestricted => 'Здоровье или секретное';

  @override
  String get aiHistory => 'История';

  @override
  String get aiNoHistory => 'Разговоров пока нет.';

  @override
  String get navArchive => 'Архив';

  @override
  String get navTrash => 'Корзина';

  @override
  String get shelfArchive => 'Архивировать';

  @override
  String get shelfInside => 'Показать содержимое';

  @override
  String get shelfUnarchive => 'Вернуть из архива';

  @override
  String shelfArchived(String title) {
    return '«$title» в архиве';
  }

  @override
  String shelfUnarchived(String title) {
    return '«$title» возвращено';
  }

  @override
  String get shelfArchiveEmpty =>
      'В архиве ничего нет. Архивируйте то, с чем закончили: оно будет убрано, а не удалено.';

  @override
  String get shelfTrashEmpty => 'Корзина пуста.';

  @override
  String get shelfAll => 'Все';

  @override
  String get shelfTasks => 'Задачи';

  @override
  String get shelfLists => 'Списки';

  @override
  String get shelfEvents => 'События';

  @override
  String get shelfDocuments => 'Документы';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'и ещё $count',
      many: 'и ещё $count',
      few: 'и ещё $count',
      one: 'и ещё $count',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'в: $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Архивировано: $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'В корзине с: $date';
  }

  @override
  String get shelfMoveToTrash => 'В корзину';

  @override
  String get shelfRestore => 'Восстановить';

  @override
  String shelfRestored(String title) {
    return '«$title» восстановлено';
  }

  @override
  String get shelfDeleteForever => 'Удалить навсегда';

  @override
  String get shelfDeleteTitle => 'Удалить навсегда?';

  @override
  String shelfDeleteBody(String title) {
    return '«$title» и всё связанное будет удалено навсегда на этом устройстве и на остальных. Это нельзя отменить.';
  }

  @override
  String get shelfDeletedForever => 'Удалено навсегда';

  @override
  String get shelfEmptyTrash => 'Очистить корзину';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента в корзине будут удалены',
      many: '$count элементов в корзине будут удалены',
      few: '$count элемента в корзине будут удалены',
      one: '$count элемент в корзине будет удалён',
    );
    return '$_temp0 навсегда на этом устройстве и на остальных. Это нельзя отменить.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента удалены навсегда',
      many: '$count элементов удалены навсегда',
      few: '$count элемента удалены навсегда',
      one: '$count элемент удалён навсегда',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Хранить удалённое';

  @override
  String get shelfKeepHelp => 'По истечении срока элементы удаляются навсегда.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Пока я не очищу корзину';

  @override
  String get shelfShowScheduled =>
      'Показывать архивные элементы в календаре и ленте';

  @override
  String get shelfShowScheduledHelp =>
      'Архивные задачи и события с расписанием остаются на своих местах. Выключено: они скрыты.';

  @override
  String get navAssistant => 'Ассистент';

  @override
  String get aiChatHint =>
      'Спросите о планах и документах или попросите что-то изменить';

  @override
  String get aiChatSend => 'Отправить';

  @override
  String get aiNewChat => 'Новый чат';

  @override
  String get aiChatIntro =>
      'Спрашивайте о задачах, событиях и документах во всех ваших пространствах. Ассистент также может предлагать изменения задач в вашем личном пространстве. Ничего не изменится, пока вы не подтвердите.';

  @override
  String get aiNotAvailable => 'Ассистент недоступен в этой версии приложения.';

  @override
  String get aiSettingsMenu => 'Настройки ассистента';

  @override
  String get aiYou => 'Вы';

  @override
  String get aiDeleteSession => 'Удалить разговор';

  @override
  String get aiSessionDeleted => 'Разговор перемещён в корзину';

  @override
  String get aiAskTitle => 'Спросить об этом документе';

  @override
  String get aiAskHint => 'Ваш вопрос';

  @override
  String get aiAsk => 'Спросить';

  @override
  String get aiSettingsHint =>
      'Модели на этом устройстве, облачная модель, часы для плана';

  @override
  String get aiLocalModels => 'Модели на этом устройстве';

  @override
  String get aiRecommended => 'Рекомендуется';

  @override
  String get aiSlowHere => 'Медленно на этом устройстве: не рекомендуется';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · около $memory ГБ памяти';
  }

  @override
  String get aiDownload => 'Скачать';

  @override
  String aiDownloading(int percent) {
    return 'Скачивание… $percent%';
  }

  @override
  String get aiUse => 'Использовать';

  @override
  String get aiInUse => 'Используется';

  @override
  String get aiDelete => 'Удалить';

  @override
  String get aiOwnFile => 'Ваш собственный файл';

  @override
  String get aiUseModelFile => 'Использовать файл модели (GGUF)';

  @override
  String get aiModelFilePath => 'Путь к файлу GGUF';

  @override
  String get aiSlowWarningTitle =>
      'Локальные модели медленно работают на телефонах';

  @override
  String get aiSlowWarningBody =>
      'На телефоне даже самая маленькая модель загружается около 2 минут, а на ответ может уходить несколько минут. Здесь лучше подходит облачная модель с вашим ключом. Всё равно скачать?';

  @override
  String get aiDownloadAnyway => 'Всё равно скачать';

  @override
  String aiDownloadBody(String size) {
    return 'Будет скачано $size. По возможности используйте Wi-Fi.';
  }

  @override
  String get aiPreferred => 'Пробовать первой';

  @override
  String get aiEngineDevice => 'Модель на этом устройстве';

  @override
  String get aiEngineCloud => 'Облачная модель';

  @override
  String get aiCloud => 'Облачная модель';

  @override
  String get aiCloudOn => 'Использовать облачную модель';

  @override
  String get aiCloudOnHint =>
      'По умолчанию выключено. Приватные элементы отправляются только с вашего согласия, данные о здоровье не отправляются никогда.';

  @override
  String get aiProvider => 'Провайдер';

  @override
  String get aiAddress => 'Адрес (https://…)';

  @override
  String get aiKey => 'API-ключ';

  @override
  String get aiKeySaved => 'Ключ для этого провайдера сохранён';

  @override
  String get aiNoKey => 'Ключ для этого провайдера не сохранён';

  @override
  String get aiSaveKey => 'Сохранить ключ';

  @override
  String get aiForgetKey => 'Удалить ключ';

  @override
  String get aiModel => 'Модель';

  @override
  String get aiLoadModels => 'Загрузить список моделей';

  @override
  String get aiCap => 'Месячный лимит токенов (пусто: без лимита)';

  @override
  String aiUsed(int count) {
    return 'Токенов использовано в этом месяце: $count';
  }

  @override
  String get aiHours => 'Часы плана дня';

  @override
  String get aiFrom => 'С';

  @override
  String get aiTo => 'До';

  @override
  String get aiLanguage => 'Язык планов';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Сохранено';

  @override
  String aiModelsFailed(String reason) {
    return 'Не удалось загрузить список моделей: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Не удалось скачать: $reason';
  }

  @override
  String get aiNotGguf => 'Это не файл модели GGUF.';

  @override
  String get extraOtherTimes => 'Другое время';

  @override
  String get extraNone => 'Другого времени нет';

  @override
  String get extraAdd => 'Добавить другое время…';

  @override
  String extraAddTitle(String title) {
    return 'Другое время для «$title»';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Изменить это время для «$title»';
  }

  @override
  String get extraChange => 'Изменить это время…';

  @override
  String get extraEditRepeat => 'Изменить этот повтор…';

  @override
  String get extraRemove => 'Удалить это время';

  @override
  String get extraRemoveAll => 'Удалить всё это время';

  @override
  String extraRemoveTooltip(String what) {
    return 'Удалить: $what';
  }

  @override
  String get extraAnother => 'Другое время';

  @override
  String get extraMove => 'Перенести это время…';

  @override
  String get extraUndoChange => 'Отменить изменение этого времени';

  @override
  String aiTerms(String provider) {
    return 'Как $provider использует ваши данные (условия)';
  }

  @override
  String get aiTermsCopied => 'Ссылка скопирована: откройте её в браузере';

  @override
  String get calScheduleEvent => 'Запланировать событие сюда…';

  @override
  String get calPickEvent => 'Какое событие запланировать?';

  @override
  String get calFilterTitle => 'Фильтр по названию';

  @override
  String get calNoTasks => 'Задач пока нет.';

  @override
  String get calNoEvents =>
      'Нет событий для планирования. Отменённое событие сначала нужно восстановить.';

  @override
  String get calNoMatch => 'Ничего не найдено.';

  @override
  String spSpaceNow(String name) {
    return 'Пространство: $name';
  }

  @override
  String get spCollapse => 'Свернуть пространства';

  @override
  String get docToolColor => 'Цвет текста';

  @override
  String get docToolHighlight => 'Выделение';

  @override
  String get docColorNone => 'Без цвета';

  @override
  String get docHighlightNone => 'Без выделения';

  @override
  String get colRed => 'Красный';

  @override
  String get colOrange => 'Оранжевый';

  @override
  String get colGreen => 'Зелёный';

  @override
  String get colBlue => 'Синий';

  @override
  String get colPurple => 'Фиолетовый';

  @override
  String get colGrey => 'Серый';

  @override
  String get colYellow => 'Жёлтый';

  @override
  String get colPink => 'Розовый';

  @override
  String get docKeepReading => 'Читать дальше';

  @override
  String get docAdd => 'Добавить';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Язык системы';

  @override
  String get languageSystemHint =>
      'Используется язык этого устройства, если LifeFlow его поддерживает, иначе английский.';

  @override
  String get languageChoose => 'Выберите язык';

  @override
  String get languageNote =>
      'Некоторые части приложения ещё не переведены и остаются на английском.';

  @override
  String get docViewAs => 'Вид';

  @override
  String get docViewList => 'Список';

  @override
  String get docViewGrid => 'Сетка';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поддокумента',
      many: '$count поддокументов',
      few: '$count поддокумента',
      one: '$count поддокумент',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'На уровень выше';

  @override
  String get docGridFolderEmpty => 'Здесь нет поддокументов.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Добавить PDF';

  @override
  String get docAddPdfHint => 'Документ с файлом внутри';

  @override
  String docNotPdf(String name) {
    return '$name не является файлом PDF.';
  }

  @override
  String get docPdfNotAttached =>
      'Документ создан, но PDF не удалось добавить в него.';

  @override
  String get docOpenLinked => 'Открыть';

  @override
  String get docPreviewEmpty => 'Этот документ пуст.';

  @override
  String get docPreviewMore => 'Документ продолжается.';

  @override
  String get docPreviewOpenHint =>
      'Откройте его, чтобы прочитать целиком, или продолжайте читать здесь.';

  @override
  String get spExpand => 'Показать пространства';

  @override
  String get calDoneReopens => 'Выполнено · при планировании откроется снова';

  @override
  String get calCancelledEvent => 'Отменено · сначала восстановите';
}
