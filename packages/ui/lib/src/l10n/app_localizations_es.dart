// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get profiles => 'Perfiles';

  @override
  String get couldNotLoadProfiles => 'No se pudieron cargar los perfiles.';

  @override
  String get profilesOnThisDevice => 'Perfiles en este dispositivo';

  @override
  String get active => 'Activo';

  @override
  String get signInToOpen => 'Inicia sesión para abrir';

  @override
  String get switchLabel => 'Cambiar';

  @override
  String deleteValue(Object value) {
    return '¿Eliminar \"$value\"?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleteProfile => 'Eliminar perfil';

  @override
  String get loadingProfiles => 'Cargando perfiles';

  @override
  String deleteValue2(Object value) {
    return 'Eliminar $value';
  }

  @override
  String get appearance => 'Apariencia';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get settings => 'Ajustes';

  @override
  String get tasks => 'Tareas';

  @override
  String get movingATaskWithSubtasksTo =>
      'Al mover a la papelera una tarea con subtareas';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Las subtareas conservadas suben un nivel.';

  @override
  String get thisSettingCouldNotBeLoaded => 'No se pudo cargar este ajuste.';

  @override
  String get askEveryTime => 'Preguntar siempre';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Mover también las subtareas a la papelera';

  @override
  String get keepTheSubtasks => 'Conservar las subtareas';

  @override
  String get about => 'Acerca de';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Las licencias del software con el que se crea LifeFlow.';

  @override
  String get calendar => 'Calendario';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'No se pudieron cargar estos ajustes.';

  @override
  String get weekStartsOn => 'La semana empieza el';

  @override
  String get monday => 'Lunes';

  @override
  String get sunday => 'Domingo';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Nuevas repeticiones mensuales en un mes sin ese día';

  @override
  String get forExampleThe31stInApril =>
      'Por ejemplo, el 31 en abril. Las repeticiones existentes conservan su elección.';

  @override
  String get skipThatMonth => 'Omitir ese mes';

  @override
  String get useTheLastDayOfThe => 'Usar el último día del mes';

  @override
  String get mostItemsInOneView => 'Máximo de elementos en una vista';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Rango máximo en días';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Recordatorios';

  @override
  String get theReminderStatusCouldNotBe =>
      'No se pudo leer el estado de los recordatorios.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Este dispositivo no muestra recordatorios.';

  @override
  String get notificationsAreOffForLifeflow =>
      'Las notificaciones de LifeFlow están desactivadas';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Activa LifeFlow en los ajustes de notificaciones del sistema para ver los recordatorios.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Los recordatorios no se mostrarán hasta que se permitan.';

  @override
  String get allow => 'Permitir';

  @override
  String get remindersAreOn => 'Los recordatorios están activados';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Los recordatorios pueden llegar con unos minutos de retraso';

  @override
  String get allowExactRemindersToGetThem =>
      'Permite los recordatorios exactos para recibirlos al minuto.';

  @override
  String get save => 'Guardar';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'De $min a $max';
  }

  @override
  String get account => 'Cuenta';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signInIsNotConfiguredIn =>
      'El inicio de sesión no está configurado en esta versión.';

  @override
  String get signOut2 => '¿Cerrar sesión?';

  @override
  String get moveYourDataToThisAccount => '¿Mover tus datos a esta cuenta?';

  @override
  String get newSpace => 'Espacio nuevo';

  @override
  String get moveMyData => 'Mover mis datos';

  @override
  String get orUseEmail => 'o usar correo electrónico';

  @override
  String get signingIn => 'Iniciando sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get yourData => 'Tus datos';

  @override
  String get exportThisProfile => 'Exportar este perfil';

  @override
  String get restoreFromAFile => 'Restaurar desde un archivo';

  @override
  String get undoLastRestore => 'Deshacer la última restauración';

  @override
  String get exportThisProfile2 => '¿Exportar este perfil?';

  @override
  String get exportLabel => 'Exportar';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Este archivo difiere de este perfil';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Solo en el archivo: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Solo en este dispositivo: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Sobrescribir todo';

  @override
  String get merge => 'Combinar';

  @override
  String get useTheNewerVersion => 'Usar la versión más reciente';

  @override
  String get addWhatIsOnlyInThe => 'Añadir lo que solo está en el archivo';

  @override
  String get someSubtasksWouldNotFit => 'Algunas subtareas no cabrían';

  @override
  String get keepThisDeviceSParents =>
      'Conservar los elementos superiores de este dispositivo';

  @override
  String get ok => 'Aceptar';

  @override
  String get aFocusSessionIsRunning => 'Hay una sesión de enfoque en curso';

  @override
  String get endItFirstOnlyOneSession =>
      'Termínala primero: solo puede haber una sesión a la vez.';

  @override
  String get openIt => 'Abrir';

  @override
  String get endTheSession => '¿Terminar la sesión?';

  @override
  String get keepGoing => 'Continuar';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Cronómetro';

  @override
  String get countsUpUntilYouEndIt =>
      'Cuenta hacia arriba hasta que se termine.';

  @override
  String get start => 'Iniciar';

  @override
  String get focus => 'Enfoque';

  @override
  String get timeIsUp => 'Se acabó el tiempo';

  @override
  String get paused => 'En pausa';

  @override
  String focusedValue(Object value) {
    return 'Enfoque: $value';
  }

  @override
  String get end => 'Terminar';

  @override
  String get cancelTheSession => '¿Cancelar la sesión?';

  @override
  String get nothingIsRecorded => 'No se registrará nada.';

  @override
  String get keepIt => 'Conservar';

  @override
  String get cancelIt => 'Cancelar sesión';

  @override
  String get cancelSession => 'Cancelar sesión';

  @override
  String get yourStopwatchIsStillRunning => 'El cronómetro sigue en marcha';

  @override
  String get endNow => 'Terminar ahora';

  @override
  String get resume => 'Reanudar';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'El pomodoro terminó mientras LifeFlow estaba cerrado';

  @override
  String get discard => 'Descartar';

  @override
  String get countUntilNow => 'Contar hasta ahora';

  @override
  String get countUntilItEnded => 'Contar hasta que terminó';

  @override
  String get aFocusSessionCouldNotBe =>
      'No se pudo recuperar una sesión de enfoque';

  @override
  String get minutes => 'Minutos';

  @override
  String get close => 'Cerrar';

  @override
  String get endFocus => 'Terminar enfoque';

  @override
  String get changeAClosedPeriod => '¿Cambiar un periodo cerrado?';

  @override
  String get changeIt => 'Cambiar';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Hábito y objetivo: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'No se pudo cargar esta tarea.';

  @override
  String get thisTaskNoLongerExists => 'Esta tarea ya no existe.';

  @override
  String get trackAsAHabit => 'Seguir como hábito';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Cada periodo se guarda como cumplido o fallido (o logrado, si hay objetivo).';

  @override
  String get habitsUsuallyRepeat => 'Los hábitos suelen repetirse';

  @override
  String get withoutARepeatThisHabitHas =>
      'Sin repetición, este hábito tiene un solo periodo.';

  @override
  String get everyDay => 'Todos los días';

  @override
  String get addATargetToMeasureProgress =>
      'Añade un objetivo para medir el progreso.';

  @override
  String get iTickIt => 'Lo marco yo';

  @override
  String get fromMeasurements => 'A partir de mediciones';

  @override
  String get add => 'Añadir';

  @override
  String get noRunningPeriod => 'Ningún periodo en curso';

  @override
  String get addAPastValue => 'Añadir un valor pasado';

  @override
  String get noEndedPeriodsYet => 'Aún no hay periodos terminados.';

  @override
  String get noMeasurementsYet => 'Aún no hay mediciones.';

  @override
  String get correct => 'Corregir…';

  @override
  String get withdraw => 'Retirar';

  @override
  String get theDayItCountsFor => 'El día al que cuenta';

  @override
  String get target => 'Objetivo';

  @override
  String get loading => 'Cargando';

  @override
  String get removeTarget => 'Quitar objetivo';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get last30Days => 'Últimos 30 días';

  @override
  String get allTime => 'Todo el tiempo';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Acciones para el valor $value de $value2';
  }

  @override
  String get correctTheValue => 'Corregir el valor';

  @override
  String get value2 => 'Valor';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get unit => 'Unidad';

  @override
  String get eachPeriodCountsThe => 'Cada periodo cuenta el';

  @override
  String get goals => 'Metas';

  @override
  String get archived => 'Archivadas';

  @override
  String get trash => 'Papelera';

  @override
  String get couldNotLoadTheGoals => 'No se pudieron cargar las metas.';

  @override
  String get restore => 'Restaurar';

  @override
  String get edit => 'Editar…';

  @override
  String get markAsDone => 'Marcar como hecha';

  @override
  String get markAsActive => 'Marcar como activa';

  @override
  String get archive => 'Archivar';

  @override
  String get unarchive => 'Desarchivar';

  @override
  String get moveToTrash => 'Mover a la papelera';

  @override
  String get thisGoalIsInTheTrash =>
      'Esta meta está en la papelera o ya no existe.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Archivada: desarchívala para modificarla.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Con hitos, el progreso cuenta los hitos marcados.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Sin hitos. En ese caso, el progreso depende de las tareas y los hábitos vinculados.';

  @override
  String dueValue(Object value) {
    return 'Vence: $value';
  }

  @override
  String get remove => 'Quitar';

  @override
  String get addMilestone => 'Añadir hito';

  @override
  String get nothingLinkedYet => 'Aún no hay nada vinculado.';

  @override
  String get linkATaskOrHabit => 'Vincular una tarea o un hábito';

  @override
  String get linkAnEvent => 'Vincular un evento';

  @override
  String goalsForTitle(Object title) {
    return 'Metas de $title';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Aún no hay metas. Añade una en la pestaña Metas.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Meta';

  @override
  String get project => 'Proyecto';

  @override
  String get newGoalOrProject => 'Nueva meta o proyecto';

  @override
  String get loadingGoals => 'Cargando metas';

  @override
  String progressValue(Object value) {
    return 'Progreso: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Acciones para $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Acciones para el hito $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Borrar $label';
  }

  @override
  String get title => 'Título';

  @override
  String get descriptionOptional => 'Descripción (opcional)';

  @override
  String get targetDate => 'Fecha objetivo';

  @override
  String get due => 'Vencimiento';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '\"$title\" se movió a la papelera. Sus tareas y eventos se conservan.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Evento guardado; sus recordatorios no: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Evento movido a la papelera.';

  @override
  String get allDayAllDayEventsNever =>
      'Todo el día. Los eventos de todo el día nunca cuentan como superpuestos.';

  @override
  String get noCalendar => 'Sin calendario';

  @override
  String get undo => 'Deshacer';

  @override
  String get locationOptional => 'Ubicación (opcional)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Programación: $taskTitle';
  }

  @override
  String get removeSchedule => 'Quitar programación';

  @override
  String get calendars => 'Calendarios';

  @override
  String get couldNotLoadTheCalendars =>
      'No se pudieron cargar los calendarios.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Aún no hay calendarios. Los eventos también pueden no tener calendario.';

  @override
  String moveNameToTheTrash(Object name) {
    return '¿Mover \"$name\" a la papelera?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Sus eventos se conservan, sin calendario.';

  @override
  String get newCalendar => 'Calendario nuevo';

  @override
  String editName(Object name) {
    return 'Editar $name';
  }

  @override
  String get editCalendar => 'Editar calendario';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Mover $name a la papelera';
  }

  @override
  String get name => 'Nombre';

  @override
  String get timeZone => 'Zona horaria';

  @override
  String get repeat => 'Repetir';

  @override
  String get every => 'Cada';

  @override
  String get withNoDayChosenItRepeats =>
      'Si no se elige ningún día, se repite el mismo día de la semana que el inicio.';

  @override
  String get lastDate => 'Última fecha';

  @override
  String get thisDevice => 'Este dispositivo';

  @override
  String get custom => 'Personalizado…';

  @override
  String get atADateAndTime => 'En una fecha y hora…';

  @override
  String get addReminder => 'Añadir recordatorio';

  @override
  String get setADateToBeReminded =>
      'Indica una fecha para recibir un recordatorio antes.';

  @override
  String get remindBefore => 'Recordar antes';

  @override
  String labelTime(Object label) {
    return 'Hora de $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Quitar hora de $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Quitar $label';
  }

  @override
  String get number => 'Número';

  @override
  String get times => 'Veces';

  @override
  String get search => 'Buscar';

  @override
  String get remindAt => 'Recordar a las';

  @override
  String get openNavigationMenu => 'Abrir menú de navegación';

  @override
  String storageWarningMessage(Object message) {
    return 'Aviso de almacenamiento. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'En ambos, pero distintos: $differing (más recientes en el archivo: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Este perfil queda exactamente igual que el archivo. Los elementos que solo están en este dispositivo pasan a la papelera.';

  @override
  String get restoreMergeHint =>
      'Se conservan los datos de este dispositivo y se toma del archivo lo que se elija abajo.';

  @override
  String get restoreNewerHint =>
      'Si un elemento está en ambos, se conserva el modificado más recientemente.';

  @override
  String get restoreUndoHint =>
      'Los datos actuales se conservan, así que la restauración se podrá deshacer después.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Enfoque de $duration. Al guardarlo se registra el tiempo trabajado; la tarea no se completa.';
  }

  @override
  String get timeIsUpLower => 'se acabó el tiempo';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Enfoque: $what, $time. Abrir';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Enfoque: $what, $time, en pausa. Abrir';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · en pausa';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes minutos. ¿Cómo se debe guardar?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Se conserva tal como estaba guardada y no se registró nada para ella ($reason). Se puede iniciar una sesión nueva.';
  }

  @override
  String get eventRepeatHint =>
      'Los cambios aquí se aplican a todas las repeticiones de este evento. Para cambiar solo una, usa sus acciones en el calendario.';

  @override
  String get closedPeriodContent =>
      'Este periodo terminó y su resultado está guardado. El cambio se evaluará con el objetivo que tenía, y quedará registrado.';

  @override
  String goalUnlink(Object item) {
    return 'Desvincular $item';
  }

  @override
  String get goalUnlinkItem => 'elemento';

  @override
  String drawerProfileLabel(Object name) {
    return 'Perfil: $name. Abrir perfiles';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Perfil: $name, $status. Abrir perfiles';
  }

  @override
  String get ovEmpty =>
      'Aún no hay tareas. Usa el botón + para añadir la primera.';

  @override
  String get ovLoading => 'Cargando tareas';

  @override
  String get ovLoadError => 'No se pudieron cargar las tareas.';

  @override
  String get ovNotInAList => 'Sin lista';

  @override
  String get ovAddMenu => 'Añadir';

  @override
  String get ovCloseAddMenu => 'Cerrar el menú de añadir';

  @override
  String get ovAddTask => 'Añadir tarea';

  @override
  String get ovNewList => 'Lista nueva';

  @override
  String get ovNewEvent => 'Evento nuevo';

  @override
  String get ovNewTask => 'Tarea nueva';

  @override
  String get ovNewSubtask => 'Subtarea nueva';

  @override
  String get ovRenameTask => 'Renombrar tarea';

  @override
  String get ovRenameList => 'Renombrar lista';

  @override
  String get ovRename => 'Renombrar';

  @override
  String get ovFocus => 'Enfoque…';

  @override
  String get ovSchedule => 'Programación…';

  @override
  String get ovHabitAndTarget => 'Hábito y objetivo…';

  @override
  String get ovGoals => 'Metas…';

  @override
  String get ovAddSubtask => 'Añadir subtarea';

  @override
  String get ovAddEvent => 'Añadir evento';

  @override
  String get ovColour => 'Color…';

  @override
  String get ovMoveUp => 'Subir';

  @override
  String get ovMoveDown => 'Bajar';

  @override
  String get ovIndent => 'Convertir en subtarea de la tarea anterior';

  @override
  String get ovOutdent => 'Subir un nivel';

  @override
  String get ovMoveToList => 'Mover a la lista…';

  @override
  String get ovMoveToListTitle => 'Mover a la lista';

  @override
  String get ovNoList => 'Sin lista';

  @override
  String get ovColourTitle => 'Color';

  @override
  String get ovNoColour => 'Sin color';

  @override
  String get ovColorRed => 'Rojo';

  @override
  String get ovColorOrange => 'Naranja';

  @override
  String get ovColorAmber => 'Ámbar';

  @override
  String get ovColorOlive => 'Oliva';

  @override
  String get ovColorGreen => 'Verde';

  @override
  String get ovColorTeal => 'Verde azulado';

  @override
  String get ovColorCyan => 'Cian';

  @override
  String get ovColorBlue => 'Azul';

  @override
  String get ovColorIndigo => 'Índigo';

  @override
  String get ovColorPurple => 'Morado';

  @override
  String get ovColorPink => 'Rosa';

  @override
  String get ovColorBrown => 'Marrón';

  @override
  String ovComplete(Object title) {
    return 'Completar $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Marcar como no hecha: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Hecha según las mediciones: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Expandir $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Contraer $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Arrastrar $title para moverla';
  }

  @override
  String ovListTrashed(Object title) {
    return '\"$title\" se movió a la papelera con sus tareas y eventos.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Evento: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Vacía',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Cronología';

  @override
  String get tlGoToToday => 'Ir a hoy';

  @override
  String get tlAllDay => 'Todo el día';

  @override
  String get tlNothingPlanned =>
      'Aún no hay nada planificado. Las tareas y eventos que planifiques aparecerán aquí.';

  @override
  String get tlNothingThisDay => 'Nada planificado.';

  @override
  String get tlShowMonth => 'Mostrar el calendario del mes';

  @override
  String get tlHideMonth => 'Ocultar el calendario del mes';

  @override
  String get tlTruncated => 'No se muestra todo';

  @override
  String get tlTruncatedHint =>
      'Hay más elementos que el límite de Ajustes → Calendario.';

  @override
  String get tlLoading => 'Cargando la cronología';

  @override
  String tlOverdue(int count) {
    return 'Vencidas ($count)';
  }

  @override
  String get tlShowOverdue => 'Mostrar las tareas vencidas';

  @override
  String get tlHideOverdue => 'Ocultar las tareas vencidas';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Día';

  @override
  String get calWeek => 'Semana';

  @override
  String get calMonth => 'Mes';

  @override
  String get calYear => 'Año';

  @override
  String get calGoToToday => 'Ir a hoy';

  @override
  String get calPrevious => 'Anterior';

  @override
  String get calNext => 'Siguiente';

  @override
  String get calZoomIn => 'Acercar';

  @override
  String get calZoomOut => 'Alejar';

  @override
  String get calShowNight => 'Mostrar las horas de la noche';

  @override
  String get calHideNight => 'Ocultar las horas de la noche';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to ocultas. Mostrar';
  }

  @override
  String get calOpenTimeline => 'Abrir la cronología';

  @override
  String get calMore => 'Más';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get calManageCalendars => 'Gestionar calendarios';

  @override
  String get calNewEvent => 'Evento nuevo';

  @override
  String get calNewTask => 'Tarea nueva';

  @override
  String get calScheduleTask => 'Programar aquí una tarea…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date a las $time';
  }

  @override
  String get calPickTask => '¿Qué tarea programar?';

  @override
  String get calNoUnscheduled =>
      'Todas las tareas abiertas ya tienen programación.';

  @override
  String get calNow => 'Ahora';

  @override
  String get calLoading => 'Cargando el calendario';

  @override
  String get calLoadError => 'No se pudo cargar el calendario.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'nada planificado',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Horas de la noche';

  @override
  String get calNightHoursHint =>
      'Ocultas en las cuadrículas de día y semana hasta que se muestren.';

  @override
  String calNightFrom(Object time) {
    return 'Desde $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Hasta $time';
  }

  @override
  String get navOverview => 'Resumen';

  @override
  String get navTimeline => 'Cronología';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get navFocus => 'Enfoque';

  @override
  String get fsToday => 'Hoy';

  @override
  String get fsLast7 => 'Últimos 7 días';

  @override
  String get fsAllTime => 'Todo';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
      zero: 'Sin sesiones',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'Los últimos 14 días';

  @override
  String get fsByTask => 'Por tarea';

  @override
  String get fsNoTask => 'Enfoque sin tarea';

  @override
  String get fsGoneTask => 'Una tarea eliminada';

  @override
  String fsLastDay(String date) {
    return 'Última: $date';
  }

  @override
  String get fsEmpty =>
      'Aún no se ha contado ninguna sesión de enfoque. Inicia una con el botón del temporizador y guárdala al terminar.';

  @override
  String get fsStart => 'Iniciar una sesión de enfoque';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Menos de un minuto';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Enfoque en esta tarea';

  @override
  String get fsTaskNone => 'Aún no se ha contado enfoque en esta tarea.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time por sesión de media';
  }

  @override
  String get fsRecent => 'Sesiones recientes';

  @override
  String continueWithProvider(String provider) {
    return 'Continuar con $provider';
  }

  @override
  String get createAccount => 'Crear una cuenta';

  @override
  String get createAccountButton => 'Crear cuenta';

  @override
  String get forgotPassword => '¿Olvidaste la contraseña?';

  @override
  String get yourName => 'Tu nombre';

  @override
  String get confirmPassword => 'Confirma la contraseña';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String passwordHint(int count) {
    return 'Al menos $count caracteres';
  }

  @override
  String passwordTooShort(int count) {
    return 'Usa al menos $count caracteres.';
  }

  @override
  String get passwordsDiffer => 'Las dos contraseñas no coinciden.';

  @override
  String get enterValidEmail => 'Introduce un correo electrónico válido.';

  @override
  String get emailCodeTitle => 'Introduce el código';

  @override
  String codeSentConfirm(String email) {
    return 'Enviamos un código de 6 dígitos a $email para confirmar la cuenta nueva. Si este correo ya tiene una cuenta, no llegará ningún código: inicia sesión o restablece su contraseña.';
  }

  @override
  String codeSentReset(String email) {
    return 'Si $email tiene una cuenta, va en camino un código de 6 dígitos para elegir una contraseña nueva.';
  }

  @override
  String get checkSpam =>
      '¿No está? Mira en la carpeta de spam o envía un código nuevo.';

  @override
  String get emailCode => 'Código de 6 dígitos';

  @override
  String get enterSixDigits => 'Introduce los 6 dígitos del correo.';

  @override
  String get sendNewCode => 'Enviar un código nuevo';

  @override
  String get newCodeSent => 'Va en camino un código nuevo.';

  @override
  String get confirmAndSignIn => 'Confirmar e iniciar sesión';

  @override
  String get resetPasswordTitle => 'Restablecer la contraseña';

  @override
  String get resetPasswordIntro =>
      'Introduce el correo de tu cuenta. Te enviaremos un código para elegir una contraseña nueva.';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get savePasswordAndSignIn => 'Guardar e iniciar sesión';

  @override
  String get passwordChanged => 'Contraseña cambiada. Has iniciado sesión.';

  @override
  String get accountCreated => 'Cuenta creada. Has iniciado sesión.';

  @override
  String get authWrongCode =>
      'El código es incorrecto o ha caducado. Envía uno nuevo.';

  @override
  String get authTooMany =>
      'Demasiados intentos. Vuelve a intentarlo en unos minutos.';

  @override
  String get authWeakPassword =>
      'Esta contraseña es demasiado débil. Usa una más larga, con letras y números.';

  @override
  String get authAccountExists =>
      'Ya existe una cuenta con este correo. Inicia sesión o restablece su contraseña.';

  @override
  String get authInvalidEmail => 'No se puede usar esta dirección de correo.';

  @override
  String get apCompleteButton => 'Casilla de completar en los elementos';

  @override
  String get apCompleteButtonHint =>
      'En el resumen, la cronología y el calendario. Desactivada: márcalo como completado desde el menú de opciones del elemento.';

  @override
  String get itMarkCompleted => 'Marcar como completado';

  @override
  String get itMarkNotCompleted => 'Marcar como no completado';

  @override
  String tpColourFromRoot(String title) {
    return 'Igual que $title';
  }

  @override
  String get placeSection => 'Lugar';

  @override
  String get placeNameHint => 'Por ejemplo: Edificio A';

  @override
  String get placeDetail => 'Detalles';

  @override
  String get placeDetailHint => 'Por ejemplo: puerta B, planta 10, sala 1016';

  @override
  String get placePoint => 'Punto en el mapa';

  @override
  String get placePointHint =>
      'Pega un enlace de mapa o escribe 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'En el mapa en $point';
  }

  @override
  String get placeNotFound =>
      'No hay un punto del mapa en este texto. Pega un enlace de mapa o dos números.';

  @override
  String get placeReadShortLink => 'Leer este enlace corto';

  @override
  String get placeShortLinkFailed =>
      'No se pudo leer este enlace corto. Ábrelo en el navegador y copia la dirección completa.';

  @override
  String get placeAdd => 'Añadir un lugar';

  @override
  String get placeEdit => 'Cambiar el lugar';

  @override
  String get placeRemove => 'Quitar';

  @override
  String get placeOpenMap => 'Abrir en el mapa';

  @override
  String get linksSection => 'Enlaces';

  @override
  String get linkAdd => 'Añadir un enlace';

  @override
  String get linkEdit => 'Cambiar el enlace';

  @override
  String get linkRemove => 'Quitar el enlace';

  @override
  String get linkUrl => 'Dirección web';

  @override
  String get linkTitle => 'Título (opcional)';

  @override
  String get linkInvalid =>
      'Escribe una dirección web, como https://example.com.';

  @override
  String get linkOpenFailed => 'No se pudo abrir.';

  @override
  String get docLinkOne => 'Vincular un documento';

  @override
  String docUnlinkFrom(String title) {
    return 'Quitar el vínculo con $title';
  }

  @override
  String get clSection => 'Lista de verificación';

  @override
  String clForDate(String date) {
    return 'Lista para $date';
  }

  @override
  String get clForThisTime => 'Lista para esta vez';

  @override
  String get clAddHint => 'Añadir un elemento';

  @override
  String get clAdd => 'Añadir';

  @override
  String get clEdit => 'Cambiar el elemento';

  @override
  String clRemove(String text) {
    return 'Quitar $text';
  }

  @override
  String clTick(String text) {
    return 'Marcar $text';
  }

  @override
  String clUntick(String text) {
    return 'Desmarcar $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get clPerTimeHint =>
      'Se marca en cada vez: abre una vez en la Cronología o en el Calendario. Los cambios aquí son para todas las veces.';

  @override
  String get clOwnNote => 'Esta vez tiene su propia lista.';

  @override
  String get clFollowNote =>
      'La lista de la tarea, marcada para esta vez. Un cambio aquí es solo para esta vez.';

  @override
  String get clEmptyOwn => 'No hay nada en la lista para esta vez.';

  @override
  String get clCopyEarlier => 'Copiar la lista de una vez anterior…';

  @override
  String get clEarlierTitle => '¿Qué lista copiar?';

  @override
  String get clNoEarlier => 'Ninguna otra vez tiene aún su propia lista.';

  @override
  String get clAnotherTime => 'Otra vez';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Acciones de la lista';

  @override
  String clTooMany(int max) {
    return 'Una lista tiene como máximo $max elementos.';
  }

  @override
  String get filesSection => 'Archivos';

  @override
  String get filesAdd => 'Añadir un archivo o una imagen';

  @override
  String get filesRemove => 'Quitar el archivo';

  @override
  String filesAlready(String name) {
    return '$name ya está aquí.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · en otro dispositivo';
  }

  @override
  String get filesElsewhereShort => 'En otro dispositivo';

  @override
  String get filesUnreadableShort => 'No se puede leer';

  @override
  String get filesOnThisDevice =>
      'Los archivos quedan en el dispositivo donde se añadieron; los demás muestran sus nombres.';

  @override
  String get tvScope => 'Los cambios se aplican a';

  @override
  String get tvEveryTime => 'Todas las veces';

  @override
  String get tvThisRepeat => 'Esta repetición';

  @override
  String tvOnlyDate(String date) {
    return 'Solo $date';
  }

  @override
  String get tvOnlyThisTime => 'Solo esta vez';

  @override
  String get tvFromTask => 'Como en la tarea';

  @override
  String get tvFromRepeat => 'Como en todas las veces de esta repetición';

  @override
  String get tvSetHere => 'Cambiado aquí';

  @override
  String get tvClear => 'Quitar este cambio';

  @override
  String get tvChooseSubtasks => 'Elegir las subtareas…';

  @override
  String get tvSubtasksTitle => 'Subtareas de estas veces';

  @override
  String get tvAllSubtasks => 'Todas las subtareas';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown de $total subtareas';
  }

  @override
  String get clRepeatOwnNote =>
      'Cada vez de esta repetición parte de esta lista.';

  @override
  String get clRepeatFollowNote =>
      'La lista de la tarea. Un cambio aquí es para todas las veces de esta repetición.';

  @override
  String get clFollowRepeatNote =>
      'La lista de esta repetición, marcada para esta vez. Un cambio aquí es solo para esta vez.';

  @override
  String get lockTitle => 'Bloquear las subtareas';

  @override
  String get lockHint =>
      'Conservan su lugar en el Resumen: no se arrastran ni se mueven.';

  @override
  String get lockLock => 'Bloquear las subtareas';

  @override
  String get lockUnlock => 'Desbloquear las subtareas';

  @override
  String subtreeCount(int done, int total) {
    return '$done de $total subtareas';
  }

  @override
  String subtreeRemove(String title) {
    return 'Quitar $title de esta vez';
  }

  @override
  String get timePageTitle => 'Esta vez';

  @override
  String get timeOpenDetails => 'Detalles de esta vez';

  @override
  String get timeOpenWholeTask => 'Ver la tarea completa';

  @override
  String get timeOpenWholeEvent => 'Ver el evento completo';

  @override
  String get timeRenameThis => 'Renombrar esta vez';

  @override
  String get timeChangePlaceThis => 'Cambiar el lugar de esta vez';

  @override
  String get timeUndoThis => 'Deshacer los cambios de esta vez';

  @override
  String timeRenamedFrom(String title) {
    return 'Solo esta vez; el evento se llama $title';
  }

  @override
  String get timeOnce => 'Una vez';

  @override
  String get timeRepeats => 'Se repite';

  @override
  String get timeExtra => 'Otra vez';

  @override
  String get timeMoved => 'Movido';

  @override
  String get timeCancelled => 'Cancelado';

  @override
  String get evNotesFromEvent => 'Como en el evento';

  @override
  String get apWorkspace => 'Espacio de trabajo en ventanas anchas';

  @override
  String get apWorkspaceHint =>
      'Barra lateral y pestañas: pantallas, tareas, veces, eventos y documentos se abren como pestañas. Desactivado: una pantalla a la vez.';

  @override
  String get wsOpenToSide => 'Abrir al lado';

  @override
  String get wsMoveLeft => 'Mover al panel de la izquierda';

  @override
  String get wsMoveRight => 'Mover al panel de la derecha';

  @override
  String get wsCloseOthers => 'Cerrar las demás pestañas';

  @override
  String get wsQuickOpenHint =>
      'Ir a una pestaña, pantalla, tarea, evento, documento u objetivo';

  @override
  String get wsQuickOpenNothing => 'No hay coincidencias';

  @override
  String get wsEventGone => 'Este evento ya no existe.';

  @override
  String get stResults => 'Tareas medidas';

  @override
  String get stSyncAssistant => 'Sincronización y asistente';

  @override
  String get apCardStyle => 'Tarjetas';

  @override
  String get apCardStyleHint =>
      'Cómo muestran su color las tareas, los eventos y las listas en el resumen y la cronología.';

  @override
  String get apCardSideBar => 'Barra lateral';

  @override
  String get apCardFilled => 'Relleno';

  @override
  String get calColours => 'Colores';

  @override
  String get calColoursHint =>
      'Sábado y domingo en los calendarios y la cronología, y los encabezados de día de la cronología.';

  @override
  String get calSaturday => 'Sábado';

  @override
  String get calSunday => 'Domingo';

  @override
  String get calDayHeaders => 'Encabezados de día en la cronología';

  @override
  String get calDayHeadersHint =>
      'Como el tema. Hoy, sábado y domingo conservan el suyo.';

  @override
  String get calColourNone => 'Ninguno (como el tema)';

  @override
  String get cpHex => 'Código hex';

  @override
  String get cpSample => 'sáb 12 · dom 13';

  @override
  String get cpNone => 'Sin color';

  @override
  String get cpUse => 'Usar';

  @override
  String get cpShade => 'Tono: saturación y brillo';

  @override
  String get cpHue => 'Matiz';

  @override
  String get docNewMindmap => 'Nuevo mapa mental';

  @override
  String get docNewFlowchart => 'Nuevo diagrama de flujo';

  @override
  String get docNewSketch => 'Nuevo boceto';

  @override
  String get docNewFlashcards => 'Nuevas tarjetas';

  @override
  String docComingSoon(String what) {
    return '$what: llegará en una versión posterior.';
  }

  @override
  String get tlShowGrid => 'Ver como cuadrícula de horas';

  @override
  String get tlShowList => 'Ver como lista';

  @override
  String get tlSkipEmptyDays => 'Omitir días sin elementos';

  @override
  String get tlShowEveryDay => 'Mostrar todos los días';

  @override
  String get stLinkPreview => 'Un documento enlazado';

  @override
  String get stLinkPreviewHint =>
      'Al tocar un enlace se ve el inicio del documento; luego ábrelo o sigue leyendo';

  @override
  String get stLinkPreviewSheet => 'Abajo';

  @override
  String get stLinkPreviewPopup => 'En una ventana emergente';

  @override
  String get docToolToggle => 'Plegable (desplegable)';

  @override
  String get docToggleOpen => 'Mostrar lo que contiene';

  @override
  String get docToggleClose => 'Ocultar lo que contiene';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas más',
      one: '1 línea más',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Tarea';

  @override
  String get addKindEvent => 'Evento';

  @override
  String get addNewSubtask => 'Nueva subtarea';

  @override
  String get addWhen => 'Cuándo';

  @override
  String get addStart => 'Inicio';

  @override
  String get addEnd => 'Fin';

  @override
  String get addDue => 'Vence';

  @override
  String get addRepeat => 'Repetir';

  @override
  String get addFullPage => 'Abrir la página completa';

  @override
  String get addTitleNeeded => 'Escribe un título.';

  @override
  String get addStartNeeded => 'Elige cuándo empieza.';

  @override
  String addSavedNotAll(String why) {
    return 'Se añadió, pero no todo: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Elegir en la cuadrícula de horas';

  @override
  String get whenOnFields => 'Elegir con los campos';

  @override
  String get gridSpansHint =>
      'Toca un hueco libre para añadirlo. El primero es su hora; los demás, otras veces.';

  @override
  String get gridZoneFirst =>
      'La cuadrícula usa la hora de este dispositivo: pon antes su zona horaria.';

  @override
  String spanRemove(String when) {
    return 'Quitar $when';
  }

  @override
  String get itemTimes => 'Sus horas';

  @override
  String get itemTimesGrid => 'Cuadrícula';

  @override
  String get itemTimesList => 'Lista';

  @override
  String get itemTimesNone => 'Aún no hay nada planificado.';

  @override
  String get calPinDocument => 'Fijar un documento aquí';

  @override
  String get calPickDocument => '¿Qué documento fijar?';

  @override
  String get calNoDocuments => 'Aún no hay documentos.';

  @override
  String pinToRead(String time) {
    return 'Para leer, $time';
  }

  @override
  String get pinRemove => 'Quitar la fijación';

  @override
  String get pinOpen => 'Abrir el documento';

  @override
  String get navArrange => 'Ordenar el menú';

  @override
  String get navArrangeSetting =>
      'Su orden y lo que muestra, en este dispositivo';

  @override
  String get navArrangeTitle => 'Ordenar el menú';

  @override
  String get navArrangeHint =>
      'Arrastra por el asa para cambiar el orden; desmarca para ocultar. Solo en este dispositivo.';

  @override
  String navArrangeDrag(String name) {
    return 'Arrastrar $name';
  }

  @override
  String get navArrangeAlways => 'Siempre visible';

  @override
  String get navArrangeReset => 'Como al principio';

  @override
  String get navArrangeDone => 'Listo';

  @override
  String get docNewFolder => 'Carpeta nueva';

  @override
  String get docRenameFolder => 'Cambiar el nombre de la carpeta';

  @override
  String get docNotInFolder => 'Sin carpeta';

  @override
  String get docMoveToFolder => 'Mover a una carpeta…';

  @override
  String get docPickFolder => '¿A qué carpeta?';

  @override
  String get docNoFolder => 'Ninguna carpeta';

  @override
  String docFolderTrashed(String title) {
    return '«$title» se movió a la papelera con sus documentos.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documentos',
      one: '1 documento',
      zero: 'Vacía',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Aún no hay documentos en esta carpeta.';

  @override
  String get mmUndo => 'Deshacer';

  @override
  String get mmRedo => 'Rehacer';

  @override
  String get mmAddChild => 'Añadir hijo';

  @override
  String get mmAddSibling => 'Añadir hermano';

  @override
  String get mmEdit => 'Editar texto';

  @override
  String get mmDelete => 'Eliminar';

  @override
  String get mmDeleteNodeOnly => 'Eliminar nodo, conservar hijos';

  @override
  String get mmDuplicate => 'Duplicar rama';

  @override
  String get mmPromote => 'Subir un nivel';

  @override
  String get mmDemote => 'Bajar un nivel';

  @override
  String get mmMoveUp => 'Subir';

  @override
  String get mmMoveDown => 'Bajar';

  @override
  String get mmCollapse => 'Contraer';

  @override
  String get mmExpand => 'Expandir';

  @override
  String get mmExpandAll => 'Expandir todo';

  @override
  String get mmCollapseAll => 'Contraer todo';

  @override
  String get mmFocusBranch => 'Centrarse en la rama';

  @override
  String get mmShowWholeMap => 'Mostrar todo el mapa';

  @override
  String get mmFitToScreen => 'Ajustar a la pantalla';

  @override
  String get mmCenterRoot => 'Centrar la raíz';

  @override
  String get mmCenterSelected => 'Centrar lo seleccionado';

  @override
  String get mmZoomIn => 'Acercar';

  @override
  String get mmZoomOut => 'Alejar';

  @override
  String get mmLink => 'Enlazar con otro nodo';

  @override
  String get mmLinkHint => 'Toca el nodo que quieres enlazar';

  @override
  String get mmCancel => 'Cancelar';

  @override
  String get mmDone => 'Listo';

  @override
  String get mmSearch => 'Buscar';

  @override
  String get mmSearchHint => 'Buscar en texto y notas';

  @override
  String get mmNoResults => 'Sin resultados';

  @override
  String get mmLayout => 'Disposición';

  @override
  String get mmTheme => 'Tema';

  @override
  String get mmExportTitle => 'Exportar';

  @override
  String get mmImportTitle => 'Importar';

  @override
  String get mmProperties => 'Propiedades';

  @override
  String get mmOutline => 'Esquema';

  @override
  String get mmText => 'Texto';

  @override
  String get mmNotes => 'Notas';

  @override
  String get mmTags => 'Etiquetas';

  @override
  String get mmAddTag => 'Añadir etiqueta';

  @override
  String get mmReferences => 'Enlaces a elementos';

  @override
  String get mmAddReference => 'Enlazar un elemento';

  @override
  String get mmRelationships => 'Enlaces entre nodos';

  @override
  String get mmRelationshipLabel => 'Etiqueta';

  @override
  String get mmRemoveRelationship => 'Quitar enlace';

  @override
  String get mmReverseRelationship => 'Invertir dirección';

  @override
  String get mmBackground => 'Relleno';

  @override
  String get mmTextColor => 'Color del texto';

  @override
  String get mmShape => 'Forma';

  @override
  String get mmBorder => 'Borde';

  @override
  String get mmIcon => 'Icono';

  @override
  String get mmBold => 'Negrita';

  @override
  String get mmItalic => 'Cursiva';

  @override
  String get mmAlignment => 'Alineación';

  @override
  String get mmClear => 'Borrar';

  @override
  String get mmNoSelection => 'Selecciona un nodo para ver sus propiedades';

  @override
  String get mmMore => 'Más';

  @override
  String get mmHiddenNodes => 'ocultos';

  @override
  String get mmMissingReference => 'No disponible';

  @override
  String get mmMinimap => 'Minimapa';

  @override
  String get mmLayoutLeftToRight => 'De izquierda a derecha';

  @override
  String get mmLayoutRightToLeft => 'De derecha a izquierda';

  @override
  String get mmLayoutTopToBottom => 'De arriba abajo';

  @override
  String get mmLayoutBalanced => 'Ambos lados';

  @override
  String get mmLayoutRadial => 'Radial';

  @override
  String get mmShapeRounded => 'Redondeado';

  @override
  String get mmShapeRectangle => 'Rectángulo';

  @override
  String get mmShapeEllipse => 'Elipse';

  @override
  String get mmShapePill => 'Píldora';

  @override
  String get mmShapeUnderline => 'Subrayado';

  @override
  String get mmShapeNone => 'Sin forma';

  @override
  String get mmBorderSolid => 'Continuo';

  @override
  String get mmBorderDashed => 'Discontinuo';

  @override
  String get mmBorderDotted => 'Punteado';

  @override
  String get mmBorderNone => 'Ninguno';

  @override
  String get mmAlignStart => 'Inicio';

  @override
  String get mmAlignCenter => 'Centro';

  @override
  String get mmAlignEnd => 'Final';

  @override
  String get mmExportPng => 'Exportar como imagen (PNG)';

  @override
  String get mmExportPdf => 'Exportar como PDF';

  @override
  String get mmExportSvg => 'Exportar como SVG';

  @override
  String get mmExportOpml => 'Exportar como esquema (OPML)';

  @override
  String get mmExportMarkdown => 'Exportar como Markdown';

  @override
  String get mmExportFailed => 'No se pudo exportar el mapa mental.';

  @override
  String get fcCanvasLabel => 'Lienzo del diagrama de flujo';

  @override
  String get fcUndo => 'Deshacer';

  @override
  String get fcRedo => 'Rehacer';

  @override
  String get fcDelete => 'Eliminar';

  @override
  String get fcDuplicate => 'Duplicar';

  @override
  String get fcCopy => 'Copiar';

  @override
  String get fcCut => 'Cortar';

  @override
  String get fcPaste => 'Pegar';

  @override
  String get fcSelectAll => 'Seleccionar todo';

  @override
  String get fcGroup => 'Agrupar';

  @override
  String get fcUngroup => 'Desagrupar';

  @override
  String get fcEditText => 'Editar texto';

  @override
  String get fcZoomIn => 'Acercar';

  @override
  String get fcZoomOut => 'Alejar';

  @override
  String get fcFitToScreen => 'Ajustar a la pantalla';

  @override
  String get fcActualSize => 'Tamaño real';

  @override
  String get fcCenterOnSelection => 'Centrar en la selección';

  @override
  String get fcSnapToGrid => 'Ajustar a la cuadrícula';

  @override
  String get fcShowGrid => 'Mostrar cuadrícula';

  @override
  String get fcPanTool => 'Herramienta de desplazamiento';

  @override
  String get fcSelectTool => 'Herramienta de selección';

  @override
  String get fcAddStep => 'Añadir paso aquí';

  @override
  String get fcPalette => 'Formas';

  @override
  String get fcProperties => 'Propiedades';

  @override
  String get fcText => 'Texto';

  @override
  String get fcNote => 'Nota';

  @override
  String get fcType => 'Tipo';

  @override
  String get fcShape => 'Forma';

  @override
  String get fcFillColor => 'Color de relleno';

  @override
  String get fcLabel => 'Etiqueta';

  @override
  String get fcCondition => 'Condición';

  @override
  String get fcRoute => 'Conector';

  @override
  String get fcDirection => 'Flechas';

  @override
  String get fcLineStyle => 'Línea';

  @override
  String get fcTitle => 'Título';

  @override
  String get fcNothingSelected => 'Nada seleccionado';

  @override
  String get fcManySelected => 'Varios elementos seleccionados';

  @override
  String get fcDefaultColor => 'Predeterminado';

  @override
  String get fcTextColor => 'Color del texto';

  @override
  String get fcLineColor => 'Color de línea';

  @override
  String get fcBold => 'Negrita';

  @override
  String get fcItalic => 'Cursiva';

  @override
  String get fcFontSize => 'Tamaño del texto';

  @override
  String get fcTags => 'Etiquetas (separadas por comas)';

  @override
  String get fcIcon => 'Icono';

  @override
  String get fcLineWidth => 'Grosor de línea';

  @override
  String get fcResetRoute => 'Restablecer trazado';

  @override
  String get fcWaypoints => 'Puntos de quiebre';

  @override
  String get fcLanes => 'Carriles';

  @override
  String get fcAddLane => 'Añadir carril';

  @override
  String get fcLaneSize => 'Ancho del carril';

  @override
  String get fcMoveEarlier => 'Subir';

  @override
  String get fcMoveLater => 'Bajar';

  @override
  String get fcDeleteLane => 'Eliminar carril';

  @override
  String get fcLaneOrientation => 'Dirección de los carriles';

  @override
  String get fcLaneRows => 'Filas';

  @override
  String get fcLaneColumns => 'Columnas';

  @override
  String get fcProfile => 'Comprobaciones';

  @override
  String get fcProfileBasic => 'Básico';

  @override
  String get fcProfileProcess => 'Proceso';

  @override
  String get fcProfileStrict => 'Estricto';

  @override
  String get fcOpenSubprocess => 'Abrir subproceso';

  @override
  String get fcCreateSubprocess => 'Crear subproceso';

  @override
  String get fcAutoLayout => 'Organizar automáticamente';

  @override
  String get fcLayoutTb => 'De arriba abajo';

  @override
  String get fcLayoutBt => 'De abajo arriba';

  @override
  String get fcLayoutLr => 'De izquierda a derecha';

  @override
  String get fcLayoutRl => 'De derecha a izquierda';

  @override
  String get fcApply => 'Aplicar';

  @override
  String get fcCancel => 'Cancelar';

  @override
  String get fcSearch => 'Buscar';

  @override
  String get fcAllTypes => 'Todos los tipos';

  @override
  String get fcNoMatches => 'Sin coincidencias';

  @override
  String get fcPrevious => 'Anterior';

  @override
  String get fcNext => 'Siguiente';

  @override
  String get fcSelectUpstream => 'Seleccionar el camino de entrada';

  @override
  String get fcSelectDownstream => 'Seleccionar el camino de salida';

  @override
  String get fcSelectConnected => 'Seleccionar los conectados';

  @override
  String get fcEditLabel => 'Editar etiqueta';

  @override
  String get fcDiagnostics => 'Revisión del diagrama';

  @override
  String get fcNoProblems => 'No se encontraron problemas.';

  @override
  String get fcMiniMap => 'Mapa general';

  @override
  String get fcTypeStart => 'Inicio';

  @override
  String get fcTypeEnd => 'Fin';

  @override
  String get fcTypeProcess => 'Proceso';

  @override
  String get fcTypeDecision => 'Decisión';

  @override
  String get fcTypeInput => 'Entrada';

  @override
  String get fcTypeOutput => 'Salida';

  @override
  String get fcTypeDocument => 'Documento';

  @override
  String get fcTypeDatabase => 'Base de datos';

  @override
  String get fcTypeSubprocess => 'Subproceso';

  @override
  String get fcTypeConnector => 'Conector';

  @override
  String get fcTypeManualOperation => 'Operación manual';

  @override
  String get fcTypeAnnotation => 'Anotación';

  @override
  String get fcExportPng => 'Exportar como imagen (PNG)';

  @override
  String get fcExportJson => 'Exportar como archivo de diagrama (JSON)';

  @override
  String get fcExportFailed => 'No se pudo exportar el diagrama de flujo.';

  @override
  String get skToolPen => 'Pluma';

  @override
  String get skToolEraser => 'Borrador de trazos';

  @override
  String get skToolSelect => 'Seleccionar y transformar';

  @override
  String get skToolPan => 'Desplazar';

  @override
  String get skToolShape => 'Forma';

  @override
  String get skToolText => 'Texto';

  @override
  String get skToolSticky => 'Nota adhesiva';

  @override
  String get skToolFrame => 'Marco';

  @override
  String get skToolConnector => 'Conector';

  @override
  String get skShapeRectangle => 'Rectángulo';

  @override
  String get skShapeRoundedRectangle => 'Rectángulo redondeado';

  @override
  String get skShapeEllipse => 'Elipse';

  @override
  String get skShapeTriangle => 'Triángulo';

  @override
  String get skShapePolygon => 'Polígono';

  @override
  String get skShapeLine => 'Línea';

  @override
  String get skShapeArrow => 'Flecha';

  @override
  String get skShapeFreeform => 'Forma libre';

  @override
  String get skModeWhiteboard => 'Modo pizarra (cambiar a Boceto)';

  @override
  String get skModeSketch => 'Modo boceto (cambiar a Pizarra)';

  @override
  String skShapeTool(String kind) {
    return 'Forma: $kind';
  }

  @override
  String get skInsertImage => 'Insertar imagen';

  @override
  String get skFrames => 'Marcos';

  @override
  String get skFrameSelection => 'Enmarcar la selección';

  @override
  String get skAddToFrame => 'Añadir al marco seleccionado';

  @override
  String get skRemoveFromFrame => 'Quitar del marco';

  @override
  String get skDeleteFrameWithContents => 'Eliminar marco con su contenido';

  @override
  String get skFillNone => 'Sin relleno';

  @override
  String get skFillLight => 'Relleno claro';

  @override
  String get skFillSolid => 'Relleno sólido';

  @override
  String skFillTooltip(String fill) {
    return 'Relleno de la forma: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Lados del polígono: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides lados';
  }

  @override
  String get skRoutingStraight => 'Recto';

  @override
  String get skRoutingOrthogonal => 'Ortogonal';

  @override
  String skRoutingTooltip(String name) {
    return 'Trazado: $name';
  }

  @override
  String get skHeadNone => 'Ninguna';

  @override
  String get skHeadArrow => 'Flecha';

  @override
  String get skHeadTriangle => 'Triángulo';

  @override
  String skHeadStartTooltip(String head) {
    return 'Inicio: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Fin: $head';
  }

  @override
  String get skDashSolid => 'Continua';

  @override
  String get skDashDashed => 'Discontinua';

  @override
  String get skDashDotted => 'Punteada';

  @override
  String skDashTooltip(String dash) {
    return 'Línea: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Quitar puntos intermedios';

  @override
  String skFontSizeTooltip(String size) {
    return 'Tamaño de fuente: $size';
  }

  @override
  String get skBold => 'Negrita';

  @override
  String get skAlignStart => 'Inicio';

  @override
  String get skAlignCenter => 'Centro';

  @override
  String get skAlignEnd => 'Fin';

  @override
  String skAlignTooltip(String align) {
    return 'Alineación: $align';
  }

  @override
  String get skStickyColor => 'Color de la nota adhesiva';

  @override
  String get skBrushPen => 'Pluma';

  @override
  String get skBrushPencil => 'Lápiz';

  @override
  String get skBrushBasic => 'Básico';

  @override
  String get skBrushHighlighter => 'Resaltador';

  @override
  String skBrushTooltip(String type) {
    return 'Pincel: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Color #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Color #$hex, seleccionado';
  }

  @override
  String skBrushWidth(String width) {
    return 'Grosor $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Opacidad $percent %';
  }

  @override
  String get skUndo => 'Deshacer';

  @override
  String get skRedo => 'Rehacer';

  @override
  String get skDeleteSelection => 'Eliminar la selección';

  @override
  String get skDuplicate => 'Duplicar';

  @override
  String get skArrange => 'Ordenar';

  @override
  String get skZToFront => 'Traer al frente';

  @override
  String get skZForward => 'Traer adelante';

  @override
  String get skZBackward => 'Enviar atrás';

  @override
  String get skZToBack => 'Enviar al fondo';

  @override
  String get skAlignAndDistribute => 'Alinear y distribuir';

  @override
  String get skAlignLeft => 'Alinear a la izquierda';

  @override
  String get skAlignCenterX => 'Centrar horizontalmente';

  @override
  String get skAlignRight => 'Alinear a la derecha';

  @override
  String get skAlignTop => 'Alinear arriba';

  @override
  String get skAlignMiddle => 'Centrar verticalmente';

  @override
  String get skAlignBottom => 'Alinear abajo';

  @override
  String get skDistributeH => 'Distribuir horizontalmente';

  @override
  String get skDistributeV => 'Distribuir verticalmente';

  @override
  String get skFitToContent => 'Ajustar al contenido';

  @override
  String get skZoom100 => 'Zoom al 100 %';

  @override
  String get skLayers => 'Capas';

  @override
  String get skAddLayer => 'Añadir capa';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Sin elementos',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Ocultar';

  @override
  String get skShowLayer => 'Mostrar';

  @override
  String get skLockLayer => 'Bloquear';

  @override
  String get skUnlockLayer => 'Desbloquear';

  @override
  String get skUntitled => 'Boceto sin título';

  @override
  String skLayerName(int number) {
    return 'Capa $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Marco $number';
  }

  @override
  String get skLossyTitle => 'Algunas imágenes no se pueden mostrar';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count imágenes',
      one: 'Falta 1 imagen',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imágenes están dañadas',
      one: '1 imagen está dañada',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first y $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Se guardan tal cual (las referencias y los datos dañados no se cambian), así que no se pierde nada, pero seguirán mostrando marcadores.';
  }

  @override
  String get skLossyConfirm => 'Guardar de todos modos';

  @override
  String get skActiveLayerMissing => 'La capa activa ya no existe.';

  @override
  String skLayerLocked(String layer) {
    return 'La capa \"$layer\" está bloqueada. Desbloquéala o elige otra capa para dibujar.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'La capa \"$layer\" está oculta. Muéstrala o elige otra capa para dibujar.';
  }

  @override
  String get skSelectOneFrame =>
      'Selecciona un marco junto con los elementos que quieras añadirle.';

  @override
  String get skElementLocked => 'Este elemento está bloqueado.';

  @override
  String get skImageMissing =>
      'Falta una imagen. Se conserva su marcador; no se ha quitado nada.';

  @override
  String get skImageDamaged =>
      'Una imagen está dañada. Se conserva su marcador; no se ha quitado nada.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count extremos de conector están unidos a objetos que faltan o no admiten conectores; se dibujan en su última posición conocida y se conservan.',
      one:
          '1 extremo de conector está unido a un objeto que falta o no admite conectores; se dibuja en su última posición conocida y se conserva.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count valores de estilo de conector no son compatibles con esta versión; se muestra el predeterminado y se conserva el original al guardar.',
      one:
          '1 valor de estilo de conector no es compatible con esta versión; se muestra el predeterminado y se conserva el original al guardar.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Este elemento ya no existe.';

  @override
  String get skRejAlreadyExists => 'Ya existe un elemento con esta identidad.';

  @override
  String get skRejInsideGroup =>
      'Este elemento está dentro de un grupo. Desagrúpalo primero.';

  @override
  String get skRejNotTopLevel =>
      'Esto solo funciona con elementos que no están dentro de un grupo.';

  @override
  String get skRejConnectorsTopLevel =>
      'Los conectores no se pueden poner dentro de un grupo.';

  @override
  String get skRejCannotAttach =>
      'Los conectores solo se pueden unir a formas, texto, notas adhesivas e imágenes.';

  @override
  String get skRejInvalidAnchor =>
      'Este punto no se puede usar para unir un conector.';

  @override
  String get skRejNoGeometry =>
      'Este elemento no tiene contorno con el que trabajar.';

  @override
  String get skRejNotALine => 'Esto solo funciona con líneas rectas y flechas.';

  @override
  String get skRejEndpointsCoincide =>
      'Los dos extremos no pueden estar en el mismo punto.';

  @override
  String get skRejNotFinite => 'Esta posición está fuera del lienzo.';

  @override
  String get skRejWouldFlip =>
      'La forma no puede hacerse más pequeña que nada.';

  @override
  String get skRejRotatedNonUniform =>
      'Los elementos girados solo se pueden redimensionar proporcionalmente.';

  @override
  String get skRejFrameNotRotatable => 'Los marcos no se pueden girar.';

  @override
  String get skRejNotAFrame => 'Elige un marco para esto.';

  @override
  String get skRejFrameInFrame =>
      'Un marco no se puede poner dentro de otro marco.';

  @override
  String get skRejAlreadyInFrame => 'Este elemento ya está en el marco.';

  @override
  String get skRejNotInFrame => 'Este elemento no está en un marco.';

  @override
  String get skRejFrameNeedsSize => 'Arrastra para dar tamaño al marco.';

  @override
  String get skRejNothingSelected => 'Selecciona algo primero.';

  @override
  String get skRejNoExtent => 'La selección no tiene tamaño.';

  @override
  String get skRejGroupNeedsTwo =>
      'Selecciona al menos dos elementos para agruparlos.';

  @override
  String get skRejDifferentLayers =>
      'Los elementos seleccionados están en capas distintas.';

  @override
  String get skRejNotAGroup => 'Esto no es un grupo.';

  @override
  String get skRejNothingToDuplicate => 'No hay nada que duplicar.';

  @override
  String get skRejAlignNeedsTwo =>
      'Selecciona al menos dos elementos para alinearlos.';

  @override
  String get skRejDistributeNeedsThree =>
      'Selecciona al menos tres elementos para distribuirlos.';

  @override
  String get skRejLastLayer => 'La última capa no se puede quitar.';

  @override
  String get skRejInvalid => 'No se pudo hacer este cambio.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'La imagen pesa $size MB; el límite es $limit MB.';
  }

  @override
  String get skImportType =>
      'Este archivo no es una imagen PNG, JPEG, WebP ni GIF.';

  @override
  String get skImportHeader =>
      'No se pudo leer la imagen; el archivo puede estar dañado.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'La imagen mide $width x $height píxeles; el límite es $limit píxeles por lado.';
  }

  @override
  String get skPlaceholderMissing => 'Falta la imagen';

  @override
  String get skPlaceholderDamaged => 'Imagen dañada';

  @override
  String get skPlaceholderUnreadable => 'Imagen ilegible';

  @override
  String skImageNotExported(String id) {
    return 'No se pudo dibujar una imagen ($id); se dibujó un marcador en su lugar.';
  }

  @override
  String get skCanvasLabel => 'Lienzo del boceto';

  @override
  String get skTextEditorLabel => 'Texto';

  @override
  String get skThisDeviceOnly => 'Solo en este dispositivo';

  @override
  String get skNeedsUpdate =>
      'Este boceto lo guardó una versión más reciente de LifeFlow. Actualiza LifeFlow para abrirlo; se conserva tal cual.';

  @override
  String get skFileMissing =>
      'El archivo de este boceto no está en este dispositivo o no se puede leer.';

  @override
  String get skReasonAutosave => 'Guardado automáticamente';

  @override
  String get skNotSavedBanner => 'Sin guardar: faltan algunas imágenes.';

  @override
  String get skExportPng => 'Exportar como PNG';

  @override
  String get skExportSkch => 'Exportar como archivo Sketch';

  @override
  String get skExportSizeTitle => 'Elige un tamaño';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Demasiado grande: más de $side px por lado o $limit MB de píxeles';
  }

  @override
  String get skExportEmpty => 'Nada que exportar: el boceto está vacío.';

  @override
  String get skExportFailed => 'No se pudo exportar.';

  @override
  String get skExportBigTitle => 'Un archivo grande';

  @override
  String skExportBigBody(int mb) {
    return 'Este archivo ocupará unos $mb MB. Se crea en memoria y puede tardar. ¿Continuar?';
  }

  @override
  String get skExportContinue => 'Exportar';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Demasiado grande para exportar: unos $mb MB; el máximo es $limit MB.';
  }

  @override
  String get dataPreparingExport => 'Preparando la exportación…';

  @override
  String get dataReadingFile => 'Leyendo el archivo…';

  @override
  String get dataRestoring => 'Restaurando…';

  @override
  String get dataExportBigTitle => 'Una exportación grande';

  @override
  String dataExportBigBody(int mb) {
    return 'Esta exportación ocupará unos $mb MB. Primero se escribe en este dispositivo y luego se copia donde elijas. ¿Continuar?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Esta exportación ocupará unos $mb MB, más de los $limit MB que admite una restauración. Puedes guardarla, pero esta versión no podrá restaurarla. ¿Continuar?';
  }

  @override
  String get syReviewSketch =>
      'Ambos dispositivos cambiaron este dibujo. Se muestra el más reciente; el otro se guarda en el Historial del boceto como copia en conflicto.';

  @override
  String get syFilesNoRoomTitle =>
      'No hay espacio en el servidor para los dibujos';

  @override
  String get syFilesNoRoomBody =>
      'El almacenamiento del servidor está lleno. Los bocetos se quedan en este dispositivo y esperan; todo lo demás se sincroniza. Los bocetos eliminados para siempre salen del servidor 30 días después, o un plan mayor da más espacio.';

  @override
  String get syFilesUnreachableTitle => 'Los dibujos esperan para enviarse';

  @override
  String get syFilesUnreachableBody =>
      'No se pudo acceder al almacenamiento de archivos del servidor. Los bocetos se quedan en este dispositivo y se envían en la próxima sincronización; todo lo demás se sincronizó.';

  @override
  String get syFilesFailedTitle => 'El servidor no aceptó los dibujos';

  @override
  String get syFilesFailedBody =>
      'Puede que aún no esté preparado para archivos. Los bocetos se quedan en este dispositivo y esperan; todo lo demás se sincroniza.';

  @override
  String syFilesRoom(String used) {
    return 'Dibujos en el servidor: $used';
  }

  @override
  String get syFilesRoomHint =>
      'Un plan gratuito guarda 1 GB de archivos en total.';

  @override
  String get syFilesRoomNearlyFull =>
      'Casi lleno: un plan gratuito guarda 1 GB de archivos en total. Elimina los bocetos que ya no necesites para hacer espacio.';

  @override
  String get navGoals => 'Metas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get navProfiles => 'Perfiles';

  @override
  String get habitsAdd => 'Añadir hábito';

  @override
  String get habitsNew => 'Hábito nuevo';

  @override
  String get habitsLoadError => 'No se pudieron cargar los hábitos.';

  @override
  String get habitsLoading => 'Cargando hábitos';

  @override
  String get habitsEmpty =>
      'Aún no hay hábitos. Añade uno con +, o abre el menú de una tarea y elige \"Hábito y objetivo…\".';

  @override
  String get habitsNoRepeat => 'Sin repetición';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Añadir una medición para $title';
  }

  @override
  String get resultsTitle => 'Tareas medidas que se marcan a mano';

  @override
  String get resultsHint =>
      'Lo que se conserva en cada periodo. Los periodos que terminen después de un cambio lo siguen; lo ya guardado no cambia.';

  @override
  String get resultsTarget => 'Juzgar por el objetivo';

  @override
  String get resultsTargetHint => 'Logrado, no logrado o sin datos.';

  @override
  String get resultsTick => 'Contar la marca';

  @override
  String get resultsTickHint => 'Cumplido si se marca; si no, fallido.';

  @override
  String get resultsCouldNotLoad => 'No se pudo cargar este ajuste.';

  @override
  String get calNewAllDayEvent => 'Evento de todo el día nuevo';

  @override
  String get apDragHandles => 'Arrastrar tiradores';

  @override
  String get apDragHandlesHint =>
      'En el Resumen. Sin ellos, mantén pulsada una fila para moverla.';

  @override
  String get apAuto => 'Automático';

  @override
  String get apAlways => 'Siempre';

  @override
  String get apNever => 'Nunca';

  @override
  String get apFont => 'Fuente';

  @override
  String get apFontSystem => 'Sistema';

  @override
  String get apTextSize => 'Tamaño del texto';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => 'Se suma al tamaño de texto del dispositivo.';

  @override
  String get tpTitle => 'Tarea';

  @override
  String get tpGone => 'Esta tarea ya no existe.';

  @override
  String get tpFocus => 'Enfoque';

  @override
  String get tpTrash => 'Mover a la papelera';

  @override
  String get tpRename => 'Renombrar';

  @override
  String tpUnder(Object title) {
    return 'Subtarea de $title';
  }

  @override
  String get tpList => 'Lista';

  @override
  String get tpColour => 'Color';

  @override
  String get tpNotes => 'Notas';

  @override
  String get tpNotesHint => 'Añadir notas';

  @override
  String get tpSaveNotes => 'Guardar notas';

  @override
  String get tpPlan => 'Plan';

  @override
  String get tpSchedule => 'Programación y recordatorios';

  @override
  String get tpNotScheduled => 'Sin programar';

  @override
  String get tpNotTracked => 'Sin seguimiento';

  @override
  String get tpSubtasks => 'Subtareas';

  @override
  String get sySync => 'Sincronización';

  @override
  String get sySyncOff =>
      'Desactivada · los datos se quedan en este dispositivo';

  @override
  String get syUpToDate => 'Sincronizado';

  @override
  String syUpToDateAt(Object time) {
    return 'Sincronizado $time';
  }

  @override
  String get syNotSyncedYet => 'Aún sin sincronizar';

  @override
  String get sySyncing => 'Sincronizando…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios por enviar',
      one: '1 cambio por enviar',
    );
    return '$_temp0';
  }

  @override
  String get syOffline =>
      'No se puede conectar con el servidor · se reintentará';

  @override
  String get sySignedOut => 'Sesión cerrada · inicia sesión para sincronizar';

  @override
  String get syUpdateNeeded => 'Actualiza LifeFlow para seguir sincronizando';

  @override
  String get syKeyChanged =>
      'Configurada de nuevo en otro dispositivo · desactiva y activa la sincronización';

  @override
  String get syWorkspaceGone => 'La copia sincronizada se eliminó';

  @override
  String get syNotYours => 'Esta cuenta no puede sincronizar este perfil';

  @override
  String get syFailed => 'Error de sincronización · se reintentará';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios por revisar',
      one: '1 cambio por revisar',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Sincronizar este perfil';

  @override
  String get sySyncThisProfileHint =>
      'Mantiene este perfil igual en los dispositivos con sesión iniciada en esta cuenta. Con cifrado de extremo a extremo: el servidor no puede leer los datos.';

  @override
  String get syNotAvailable =>
      'La sincronización no está disponible en esta versión de LifeFlow.';

  @override
  String get sySignInFirst =>
      'Inicia sesión en una cuenta para sincronizar este perfil.';

  @override
  String get syLockedProfile =>
      'Sesión cerrada. Vuelve a iniciar sesión para sincronizar este perfil.';

  @override
  String get syOpenProfiles => 'Abrir perfiles';

  @override
  String get sySyncNow => 'Sincronizar ahora';

  @override
  String get syWhenToSync => 'Cuándo sincronizar';

  @override
  String get syAutomatic => 'Automática';

  @override
  String get syAutomaticHint =>
      'Al abrir la app, unos segundos después de un cambio y cada pocos minutos mientras está abierta';

  @override
  String get syOnlySyncNow => 'Solo al pulsar “Sincronizar ahora”';

  @override
  String get syOnlySyncNowHint =>
      'No se envía ni se recibe nada hasta pulsarlo';

  @override
  String get syUndoJoin => 'Deshacer la unión';

  @override
  String get syUndoJoinHint =>
      'Deja este dispositivo como estaba antes de unirse. Lo que ya envió se queda en los demás dispositivos.';

  @override
  String get syUndoJoinTitle => '¿Deshacer la unión?';

  @override
  String get syUndoJoinBody =>
      'Este dispositivo vuelve a sus datos de antes de unirse y la sincronización se desactiva. Lo que ya envió se queda en los demás dispositivos.';

  @override
  String get syUndo => 'Deshacer';

  @override
  String get syUndone =>
      'Este dispositivo vuelve a estar como antes de unirse.';

  @override
  String get syTurnOffTitle => '¿Desactivar la sincronización?';

  @override
  String get syTurnOffBody =>
      'Este dispositivo deja de sincronizar este perfil. Sus datos se quedan aquí y los demás dispositivos conservan sus copias.';

  @override
  String get syTurnOff => 'Desactivar';

  @override
  String get syTurnedOff =>
      'Sincronización desactivada. Los datos se quedan en este dispositivo.';

  @override
  String get syDeleteServer => 'Eliminar mis datos del servidor';

  @override
  String get syDeleteServerHint =>
      'Elimina la copia sincronizada. Los datos de este dispositivo se conservan.';

  @override
  String get syDeleteServerTitle => '¿Eliminar tus datos del servidor?';

  @override
  String get syDeleteServerBody =>
      'La copia cifrada del servidor se elimina y la sincronización se desactiva. Este dispositivo conserva sus datos. Los demás dispositivos conservan los suyos, pero ya no pueden sincronizar.';

  @override
  String get syDelete => 'Eliminar';

  @override
  String get syDeleted => 'Tus datos se eliminaron del servidor.';

  @override
  String get syUpdateTitle => 'Actualizar LifeFlow';

  @override
  String get syUpdateBody =>
      'Otro dispositivo usa una versión más reciente de LifeFlow. Este dispositivo sigue enviando sus cambios, pero no puede recibir los más nuevos hasta que se actualice.';

  @override
  String get syKeyChangedTitle => 'La sincronización se configuró de nuevo';

  @override
  String get syKeyChangedBody =>
      'Otro dispositivo configuró de nuevo la sincronización con una clave nueva. Desactiva la sincronización aquí y vuelve a activarla con la nueva clave de recuperación o frase de contraseña.';

  @override
  String get syWorkspaceGoneTitle => 'La copia sincronizada se eliminó';

  @override
  String get syWorkspaceGoneBody =>
      'La copia sincronizada de este perfil se eliminó del servidor. Desactiva la sincronización aquí. Al volver a activarla se crea una copia sincronizada nueva.';

  @override
  String get syReviewsTitle => 'Cambios por revisar';

  @override
  String get syNoReviews => 'Nada que revisar.';

  @override
  String get syReviewChanged =>
      'Cambiado en dos dispositivos. Se conservó el cambio más reciente.';

  @override
  String get syReviewDeleted =>
      'Eliminado en un dispositivo y editado en otro. Está en la papelera con las ediciones: restáuralo desde la papelera para recuperarlo.';

  @override
  String get syReviewUnreadable =>
      'Un cambio que esta versión de LifeFlow no puede leer.';

  @override
  String get syKeptValue => 'Conservado';

  @override
  String get syOtherValue => 'El otro cambio';

  @override
  String get syEmptyValue => '(vacío)';

  @override
  String get syKeepThis => 'Conservar este';

  @override
  String get syTakeOther => 'Tomar el otro';

  @override
  String get syDismiss => 'Aceptar';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Tarea',
        'event': 'Evento',
        'taskList': 'Lista',
        'calendar': 'Calendario',
        'schedule': 'Programación',
        'reminder': 'Recordatorio',
        'exception': 'Cambio en una repetición',
        'goal': 'Meta',
        'milestone': 'Hito',
        'goalLink': 'Vínculo de meta',
        'focusSession': 'Sesión de enfoque',
        'periodResult': 'Resultado de hábito',
        'workspaceSettings': 'Ajustes',
        'document': 'Documento',
        'documentRevision': 'Versión del documento',
        'documentLink': 'Vínculo de documento',
        'aiSession': 'Sesión del asistente',
        'aiMessage': 'Mensaje del asistente',
        'aiProposal': 'Propuesta del asistente',
        'sketch': 'Boceto',
        'other': 'Elemento',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Activar la sincronización';

  @override
  String get syChecking => 'Comprobando la cuenta…';

  @override
  String get syTryAgain => 'Reintentar';

  @override
  String get syProtectTitle => '¿Cómo proteger los datos?';

  @override
  String get syProtectBody =>
      'Los datos se cifran en este dispositivo antes de enviarse. Para abrirlos en otro dispositivo hace falta una de estas opciones. Si se pierde, la copia sincronizada no se puede abrir, ni siquiera nosotros.';

  @override
  String get syUseRecoveryKey => 'Clave de recuperación (recomendada)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 palabras, generadas automáticamente. Anótalas o guárdalas.';

  @override
  String get syUsePassphrase => 'Frase de contraseña';

  @override
  String get syUsePassphraseHint =>
      'Una frase larga a elegir, de al menos 12 caracteres.';

  @override
  String get syYourRecoveryKey => 'Tu clave de recuperación';

  @override
  String get syRecoveryKeyBody =>
      'Anota estas 24 palabras en orden, o guárdalas en un archivo, y consérvalas en un lugar seguro. Hacen falta para sincronizar otro dispositivo.';

  @override
  String get syRecoveryKeyQr => 'Código QR de la clave de recuperación';

  @override
  String get sySaveToFile => 'Guardar en un archivo';

  @override
  String get sySaved => 'Guardado.';

  @override
  String get syRecoveryKeyFileHeader =>
      'Clave de recuperación de LifeFlow. Guárdala bien: quien la tenga junto con tu cuenta puede leer tus datos sincronizados.';

  @override
  String get syNext => 'Siguiente';

  @override
  String get syBack => 'Atrás';

  @override
  String get syConfirmKeyTitle => 'Confirma la clave de recuperación';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Escribe las palabras $first y $second de la clave de recuperación.';
  }

  @override
  String syWordN(int n) {
    return 'Palabra $n';
  }

  @override
  String get syTurnOn => 'Activar sincronización';

  @override
  String get syChoosePassphrase => 'Elige una frase de contraseña';

  @override
  String get syPassphrase => 'Frase de contraseña';

  @override
  String get syRepeatPassphrase => 'Repite la frase de contraseña';

  @override
  String get syPassphraseHint =>
      'Al menos 12 caracteres. Unas cuantas palabras sin relación son fáciles de recordar y difíciles de adivinar.';

  @override
  String get syPassphrasesDiffer =>
      'Las dos frases de contraseña no coinciden.';

  @override
  String get syJoinTitle => 'Unirse a los datos sincronizados';

  @override
  String get syJoinBody =>
      'Esta cuenta ya sincroniza desde otro dispositivo. Desbloquea sus datos:';

  @override
  String get syRecoveryKey => 'Clave de recuperación';

  @override
  String get syRecoveryKeyHint => 'Las 24 palabras, separadas por espacios';

  @override
  String get syJoinWhat => '¿Y los datos que ya hay en este dispositivo?';

  @override
  String get syJoinMerge => 'Añadirlos a los datos sincronizados (recomendado)';

  @override
  String get syJoinMergeHint =>
      'Se conservan ambos: los datos de este dispositivo y los de la cuenta.';

  @override
  String get syJoinReplace => 'Usar solo los datos sincronizados';

  @override
  String get syJoinReplaceHint =>
      'Los datos de este dispositivo se guardan primero en un archivo y luego se reemplazan. Se puede deshacer.';

  @override
  String get syJoin => 'Unirse';

  @override
  String get syTurnedOn => 'Sincronización activada.';

  @override
  String get syJoined => 'Este dispositivo ya se sincroniza con la cuenta.';

  @override
  String get syExportSaved =>
      'Los datos anteriores de este dispositivo se guardaron en un archivo.';

  @override
  String get syExportNotSaved =>
      'Los datos anteriores de este dispositivo no se guardaron en un archivo. Aún se puede deshacer la unión.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'No se puede conectar con el servidor. Revisa la conexión e inténtalo de nuevo.',
        'signedOut':
            'La sesión está cerrada. Vuelve a iniciar sesión en Perfiles.',
        'notYours': 'Esta cuenta no puede sincronizar este perfil.',
        'recoveryKeyNotConfirmed':
            'Las palabras no coinciden. Revisa las palabras de esas posiciones.',
        'recoveryKeyInvalid': 'No es una clave de recuperación válida.',
        'wrongRecoveryKey':
            'Esa clave de recuperación no abre los datos de esta cuenta.',
        'wrongPassphrase':
            'Esa frase de contraseña no abre los datos de esta cuenta.',
        'passphraseTooShort': 'Usa al menos 12 caracteres.',
        'passphraseTooCommon':
            'Esa frase de contraseña es demasiado común. Elige otra.',
        'alreadyOn': 'La sincronización ya está activada.',
        'notOn': 'La sincronización está desactivada.',
        'nothingToUndo': 'No hay nada que deshacer.',
        'reviewGone': 'Ya se cerró, o su elemento ya no existe.',
        'other': 'Algo salió mal. Inténtalo de nuevo.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Espacios';

  @override
  String get spPersonal => 'Personal';

  @override
  String get spNewSpace => 'Espacio nuevo…';

  @override
  String get spJoinSpace => 'Unirse con un código…';

  @override
  String spChooseSpace(String name) {
    return 'Espacios: $name';
  }

  @override
  String get spUnnamed => 'Un espacio compartido';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Propietario',
        'editor': 'Editor',
        'viewer': 'Lector',
        'other': 'Miembro',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Solo lectura';

  @override
  String get spLeftCopy =>
      'Una copia de solo lectura: ya no formas parte de este espacio';

  @override
  String get spLeftExport =>
      'Ya no formas parte de este espacio. Exporta una copia y luego quítalo.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Detalles del espacio';
  }

  @override
  String get spSpaceName => 'Nombre del espacio';

  @override
  String get spCreate => 'Crear';

  @override
  String get spCreated =>
      'El espacio está listo. Invita a alguien desde sus detalles.';

  @override
  String get spJoinTitle => 'Unirse a un espacio';

  @override
  String get spJoinHint =>
      'El código o el enlace lifeflow://join/ que te dieron';

  @override
  String get spJoinNameHint => 'Cómo te reconocerán los demás del espacio';

  @override
  String get spJoinNameNeeded =>
      'Escribe tu nombre: los demás del espacio te reconocerán por él.';

  @override
  String get spLook => 'Ver';

  @override
  String spInvitedAs(String role) {
    return 'Te invitan como $role.';
  }

  @override
  String get spJoinApproveNote =>
      'El propietario te deja entrar después de que lo pidas. Hasta entonces no ves nada del espacio.';

  @override
  String get spJoinAtOnceNote => 'Entras en cuanto te unes.';

  @override
  String get spRulesTitle => 'Reglas del espacio';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Si te vas o te quitan, el espacio desaparece de tus dispositivos.',
        'disappearWithExport':
            'Si te vas o te quitan, puedes exportar una copia antes; después desaparece de tus dispositivos.',
        'keepReadOnly':
            'Si te vas o te quitan, conservas una copia de solo lectura de lo que había.',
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
        'ownerOnly': 'Solo el propietario puede exportar el espacio.',
        'everyMember': 'Cualquier miembro puede exportar el espacio.',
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
        'approve': 'El propietario aprueba quién se une.',
        'joinAtOnce': 'Las personas se unen al instante con un código.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow respeta estas reglas, pero cualquiera del espacio puede leerlo todo mientras forme parte de él, y puede hacer capturas de pantalla o copiarlo a mano.';

  @override
  String get spJoin => 'Unirse';

  @override
  String get spAskedToJoin =>
      'Has pedido unirte. El propietario te dejará entrar.';

  @override
  String get spJoined => 'Ya formas parte del espacio.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Primero inicia sesión en una cuenta (Perfiles).',
        'syncOff':
            'Primero activa la sincronización (Ajustes → Sincronización): lleva las claves de tus espacios.',
        'offline':
            'No se puede conectar con el servidor. Revisa la conexión e inténtalo de nuevo.',
        'notAllowed': 'Tu rol en este espacio no permite eso.',
        'noSuchInvitation':
            'Ese código no es válido: ya se usó, se canceló o caducó.',
        'alreadyMember': 'Ya formas parte de este espacio.',
        'spaceFull': 'Este espacio ya tiene 10 miembros.',
        'tooManySpaces': 'Ya formas parte de 10 espacios.',
        'ownerMustHandOver':
            'Nombra a otra persona como propietaria antes de irte.',
        'changedSinceShown': 'Algo cambió desde que lo viste. Vuelve a mirar.',
        'cannotMove': 'No se puede mover.',
        'exportNotAllowed':
            'La regla de exportación del espacio no te permite exportarlo.',
        'other': 'Algo salió mal. Inténtalo de nuevo.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Detalles del espacio';

  @override
  String get spRename => 'Renombrar el espacio';

  @override
  String get spYourName => 'Tu nombre en este espacio';

  @override
  String get spYourNameHint => 'Se muestra a los demás miembros';

  @override
  String get spMembers => 'Miembros';

  @override
  String get spWaiting => 'Piden unirse';

  @override
  String get spApprove => 'Dejar entrar';

  @override
  String get spTurnDown => 'Rechazar';

  @override
  String get spRemove => 'Quitar del espacio';

  @override
  String spRemoveConfirm(String name) {
    return '¿Quitar a $name? Ya no podrá abrir el espacio; lo que quede en sus dispositivos depende de la regla de salida del espacio.';
  }

  @override
  String spMakeRole(String role) {
    return 'Cambiar a $role';
  }

  @override
  String get spHandOver => 'Nombrar propietario';

  @override
  String spHandOverConfirm(String name) {
    return '¿Nombrar a $name propietario? Pasarás a ser editor.';
  }

  @override
  String spYou(String name) {
    return '$name (tú)';
  }

  @override
  String get spSomeone => 'Un miembro';

  @override
  String spMemberActions(String name) {
    return 'Acciones para $name';
  }

  @override
  String get spInvite => 'Invitar a alguien';

  @override
  String get spInviteRole => 'Como';

  @override
  String get spInviteKind => 'Cómo entra';

  @override
  String get spInviteApprove => 'Yo apruebo quién se une';

  @override
  String get spInviteAtOnce => 'Unirse al instante';

  @override
  String get spInviteAtOnceWarning =>
      'Cualquiera que reciba este código antes de que se use puede unirse. Envíalo solo a esa persona.';

  @override
  String get spInviteMake => 'Crear la invitación';

  @override
  String get spInviteReady =>
      'Envía esto a la persona, por cualquier mensajería';

  @override
  String get spInviteCode => 'Código';

  @override
  String get spInviteLink => 'Enlace';

  @override
  String get spCopy => 'Copiar';

  @override
  String get spCopied => 'Copiado.';

  @override
  String get spInviteQr => 'Código QR de la invitación';

  @override
  String get spInviteOnce => 'Para una persona, válida durante 7 días.';

  @override
  String get spOpenInvitations => 'Invitaciones abiertas';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · hasta el $date';
  }

  @override
  String get spCancelInvitation => 'Cancelar la invitación';

  @override
  String get spRules => 'Reglas';

  @override
  String get spRuleLeave => 'Cuando alguien se va';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'El espacio desaparece',
        'disappearWithExport': 'Puede exportar antes',
        'keepReadOnly': 'Conserva una copia de solo lectura',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Quién puede exportar';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Solo el propietario',
        'everyMember': 'Cualquier miembro',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Invitaciones por defecto';

  @override
  String spRulesChanged(String name) {
    return 'El propietario cambió las reglas de $name.';
  }

  @override
  String get spGotIt => 'Entendido';

  @override
  String get spExport => 'Exportar una copia';

  @override
  String get spExported => 'Guardado.';

  @override
  String get spLeave => 'Salir del espacio';

  @override
  String spLeaveConfirm(String name) {
    return '¿Salir de $name?';
  }

  @override
  String get spDelete => 'Eliminar el espacio para todos';

  @override
  String spDeleteConfirm(String name) {
    return '¿Eliminar $name para todos? Nadie podrá volver a abrirlo.';
  }

  @override
  String get spForget => 'Quitar esta copia';

  @override
  String get spMoveTo => 'Mover a un espacio…';

  @override
  String get spMoveOut => 'Mover a Personal…';

  @override
  String get spPickSpace => '¿A qué espacio mover?';

  @override
  String spMoveTitle(String name) {
    return '¿Mover a $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Todos en $name verán:';
  }

  @override
  String get spMoveOutBody =>
      'Sale del espacio: para los demás es como si se eliminara. Se mueve:';

  @override
  String get spMoveNotes => 'Sus notas';

  @override
  String get spMoveDates => 'Sus fechas y repeticiones';

  @override
  String spMoveMore(int n) {
    return 'y $n más';
  }

  @override
  String get spMoveStays =>
      'Los recordatorios y el seguimiento se quedan contigo.';

  @override
  String get spMove => 'Mover';

  @override
  String get spMoved => 'Movido.';

  @override
  String spCannotMove(String reason) {
    return 'No se puede mover: $reason';
  }

  @override
  String get spAssignedTo => 'Asignada a';

  @override
  String get spNobody => 'Nadie';

  @override
  String get spAssignedToMe => 'Asignadas a mí';

  @override
  String spChangedBy(String name, String time) {
    return 'Cambiado por $name, $time';
  }

  @override
  String get spSpaceDetails => 'Detalles';

  @override
  String get spNoSpaces => 'Los espacios no están disponibles en esta versión.';

  @override
  String get spSyncNow => 'Sincronizar ahora';

  @override
  String get navDocuments => 'Documentos';

  @override
  String get docNew => 'Documento nuevo';

  @override
  String get docNewSub => 'Subdocumento nuevo';

  @override
  String get docTitleLabel => 'Título';

  @override
  String get docUntitled => 'Sin título';

  @override
  String get docSearchHint => 'Buscar documentos y tareas';

  @override
  String get docEmpty =>
      'Aún no hay documentos. Añade uno con + y escribe [[ en él para vincular otro.';

  @override
  String get docTrash => 'Papelera';

  @override
  String get docTrashEmpty => 'La papelera está vacía.';

  @override
  String get docLoading => 'Cargando documentos';

  @override
  String get docCouldNotLoad => 'No se pudieron cargar los documentos.';

  @override
  String docNoResults(String query) {
    return 'No se encontró nada para “$query”.';
  }

  @override
  String get docResultsDocuments => 'Documentos';

  @override
  String get docResultsTasks => 'Tareas';

  @override
  String get docMoveUnder => 'Mover dentro de…';

  @override
  String get docPickParent => 'Mover dentro de';

  @override
  String get docTopLevel => 'En el nivel superior';

  @override
  String get docHistory => 'Historial';

  @override
  String get docLinkItem => 'Vincular a una tarea o meta…';

  @override
  String get docSaved => 'Guardado';

  @override
  String get docSaving => 'Guardando…';

  @override
  String get docUnsaved => 'Aún sin guardar';

  @override
  String get docViewOnly => 'Solo lectura';

  @override
  String get docTitleEdit => 'Editar el título';

  @override
  String get docTitleDone => 'Terminar con el título';

  @override
  String get docStopReading => 'Detener la lectura en voz alta';

  @override
  String get docLinksMenu => 'Retroenlaces y elementos vinculados';

  @override
  String get docInTrash =>
      'Este documento está en la papelera. Restáuralo para modificarlo.';

  @override
  String get docUnreadable =>
      'No se puede mostrar este documento: lo escribió una versión más reciente de LifeFlow o está dañado. Su historial puede contener una versión que sí se abra.';

  @override
  String get docGone => 'Este documento ya no está aquí.';

  @override
  String get docBacklinks => 'Retroenlaces';

  @override
  String get docNoBacklinks => 'Aún no hay enlaces de documentos aquí.';

  @override
  String get docLinked => 'Vinculado';

  @override
  String get docNoLinked =>
      'No está vinculado a una tarea, un evento ni una meta.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks retroenlaces',
      one: '1 retroenlace',
      zero: 'Sin retroenlaces',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked vinculados',
      one: '1 vinculado',
      zero: 'nada vinculado',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Desvincular';

  @override
  String docRevision(int version) {
    return 'Versión $version';
  }

  @override
  String get docReasonSave => 'Guardada';

  @override
  String get docReasonConflict => 'Conservada de un cambio en dos dispositivos';

  @override
  String get docReasonRestore => 'Se restauró una versión anterior';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'tú';

  @override
  String docOnDevice(String who, String device) {
    return '$who, en $device';
  }

  @override
  String get docRestoreVersion => 'Restaurar esta versión';

  @override
  String get docRestored => 'Restaurada como versión nueva.';

  @override
  String get docVersionUnreadable => 'No se puede mostrar esta versión.';

  @override
  String get docLinkPickerTitle => 'Vincular a un documento';

  @override
  String get docLinkPickerHint => 'Buscar un documento';

  @override
  String docCreateNamed(String title) {
    return 'Crear “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” está en la papelera. Restáuralo para abrirlo.';
  }

  @override
  String get docLinkMissing =>
      'Este enlace apunta a un documento que no está aquí.';

  @override
  String docLinkCopied(String url) {
    return 'Dirección copiada: $url';
  }

  @override
  String get docAttach => 'Adjuntar un archivo';

  @override
  String docFileTooLarge(String size) {
    return 'Este archivo supera $size.';
  }

  @override
  String get docFileNotKept => 'No se pudo conservar el archivo.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'En otro dispositivo · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'No se puede leer · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Guardar una copia';

  @override
  String docFileSaved(String name) {
    return 'Copia de $name guardada.';
  }

  @override
  String docTrashed(String title) {
    return '“$title” y sus subdocumentos están en la papelera.';
  }

  @override
  String get docItemDocuments => 'Documentos';

  @override
  String get docPickItemTitle => 'Vincular a una tarea o meta';

  @override
  String get docPickItemHint => 'Buscar una tarea';

  @override
  String get docGoalsHeader => 'Metas';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Tarea',
        'event': 'Evento',
        'goal': 'Meta',
        'other': 'Elemento',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Ya no está aquí';

  @override
  String get docItemTrashed => 'En la papelera';

  @override
  String get docItemDone => 'Hecho';

  @override
  String get docItemCancelled => 'Cancelado';

  @override
  String get docPlaceholder =>
      'Escribe aquí. Escribe [[ para vincular un documento.';

  @override
  String get docToolParagraph => 'Texto';

  @override
  String get docToolHeading1 => 'Título 1';

  @override
  String get docToolHeading2 => 'Título 2';

  @override
  String get docToolHeading3 => 'Título 3';

  @override
  String get docToolBullet => 'Lista con viñetas';

  @override
  String get docToolNumbered => 'Lista numerada';

  @override
  String get docToolTodo => 'Lista de tareas';

  @override
  String get docToolQuote => 'Cita';

  @override
  String get docToolCode => 'Bloque de código';

  @override
  String get docToolBold => 'Negrita';

  @override
  String get docToolItalic => 'Cursiva';

  @override
  String get docToolUnderline => 'Subrayado';

  @override
  String get docToolStrike => 'Tachado';

  @override
  String get docToolInlineCode => 'Código';

  @override
  String get docToolLink => 'Vincular a un documento';

  @override
  String get docToolIndent => 'Aumentar sangría';

  @override
  String get docToolOutdent => 'Reducir sangría';

  @override
  String get docToolUndo => 'Deshacer';

  @override
  String get docToolRedo => 'Rehacer';

  @override
  String get docChangedElsewhere =>
      'Este documento también cambió en otro dispositivo mientras se escribía. Ambas versiones están en su historial.';

  @override
  String get docOpenAgain => 'Abrir de nuevo';

  @override
  String pdfOpen(String name) {
    return 'Abrir $name';
  }

  @override
  String get pdfFind => 'Buscar en el PDF';

  @override
  String get pdfFindHint => 'Buscar';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index de $count';
  }

  @override
  String get pdfNoMatches => 'Sin resultados';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Buscando…';

  @override
  String get pdfPreviousMatch => 'Resultado anterior';

  @override
  String get pdfNextMatch => 'Resultado siguiente';

  @override
  String get pdfCloseFind => 'Cerrar búsqueda';

  @override
  String get pdfZoomIn => 'Acercar';

  @override
  String get pdfZoomOut => 'Alejar';

  @override
  String get pdfPreviousPage => 'Página anterior';

  @override
  String get pdfNextPage => 'Página siguiente';

  @override
  String pdfPageOf(int page, int count) {
    return 'Página $page de $count';
  }

  @override
  String get pdfCopy => 'Copiar el texto seleccionado';

  @override
  String get pdfCopied => 'Texto seleccionado copiado.';

  @override
  String get pdfCopyNotAllowed => 'Este PDF no permite copiar su texto.';

  @override
  String get pdfPasswordTitle => 'Contraseña';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” está protegido con contraseña.';
  }

  @override
  String get pdfPasswordWrong =>
      'La contraseña no es correcta. Inténtalo de nuevo.';

  @override
  String get pdfPasswordOpen => 'Abrir';

  @override
  String get pdfNeedsPassword => 'Este PDF solo se abre con su contraseña.';

  @override
  String get pdfCannotOpen => 'No se puede abrir este PDF. Puede estar dañado.';

  @override
  String get pdfTryAgain => 'Reintentar';

  @override
  String get docResultsFiles => 'En archivos PDF';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, página $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'En “$title”';
  }

  @override
  String get docReadAloud => 'Leer en voz alta';

  @override
  String get ttsPlay => 'Leer';

  @override
  String get ttsPause => 'Pausar';

  @override
  String get ttsClose => 'Detener lectura';

  @override
  String get ttsPrevious => 'Frase anterior';

  @override
  String get ttsNext => 'Frase siguiente';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Frase $n de $count';
  }

  @override
  String get ttsSpeed => 'Velocidad';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Voz';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'vietnamita',
        'en': 'inglés',
        'other': 'este idioma',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Este dispositivo no tiene voz en $language. Se puede elegir otra voz.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Para añadir una: Configuración de Windows → Hora e idioma → Voz → Agregar voces.';

  @override
  String get ttsAddVoiceAndroid =>
      'Para añadir una: Ajustes de Android → Salida de texto a voz, y luego instala los datos de voz del motor de voz (por ejemplo, Servicios de voz de Google).';

  @override
  String get ttsNoVoices =>
      'Este dispositivo no tiene voces para leer en voz alta.';

  @override
  String get ttsNothingToRead => 'Este documento no tiene texto para leer.';

  @override
  String get ttsCouldNotRead => 'La voz se detuvo: no pudo leer esta frase.';

  @override
  String get ttsLoading => 'Buscando voces…';

  @override
  String get aiAssistant => 'Asistente';

  @override
  String get aiPlanMyDay => 'Planificar mi día';

  @override
  String get aiFixConflicts => 'Resolver conflictos';

  @override
  String get aiPlanThisDay => 'Planificar este día con el asistente';

  @override
  String get aiAskAssistant => 'Preguntar al asistente';

  @override
  String aiDayLabel(String date) {
    return 'Día: $date';
  }

  @override
  String get aiChangeDay => 'Cambiar el día';

  @override
  String get aiYourNote => '¿Algo que añadir? (opcional)';

  @override
  String get aiWorking => 'El asistente está trabajando…';

  @override
  String get aiStop => 'Detener';

  @override
  String get aiApprove => 'Aprobar';

  @override
  String get aiApproveAll => 'Aprobar todo';

  @override
  String get aiDismiss => 'Descartar';

  @override
  String get aiRegenerate => 'Regenerar';

  @override
  String get aiStatusProposed => 'Propuesto';

  @override
  String get aiStatusApplied => 'Aplicado';

  @override
  String get aiStatusStale => 'Desactualizado: algo cambió desde entonces';

  @override
  String get aiStatusFailed => 'No se pudo aplicar';

  @override
  String get aiStatusDismissed => 'Descartado';

  @override
  String get aiNothingChangesUntil => 'Nada cambia hasta que se apruebe.';

  @override
  String get aiNothingToPlan =>
      'No hay ninguna tarea abierta sin hora para planificar ese día.';

  @override
  String get aiNoConflicts => 'No hay conflictos ese día.';

  @override
  String get aiNothingPlaced => 'El asistente no colocó nada.';

  @override
  String get aiDeclinedNoEngine =>
      'Primero configura un modelo: Ajustes → Asistente.';

  @override
  String get aiDeclinedPrivacy =>
      'Ningún modelo permitido puede recibir estos datos, así que no se envió nada.';

  @override
  String get aiDeclinedSpace =>
      'El asistente solo funciona en el espacio personal.';

  @override
  String get aiFailNotReady =>
      'El modelo no está listo. Revisa Ajustes → Asistente.';

  @override
  String get aiFailUnauthorized => 'El proveedor rechazó la clave.';

  @override
  String get aiFailRateLimited =>
      'El proveedor pide esperar un momento. Inténtalo más tarde.';

  @override
  String get aiFailNetwork => 'Sin conexión con el proveedor.';

  @override
  String get aiFailCap =>
      'Esto superaría el límite mensual de tokens, así que no se envió.';

  @override
  String get aiFailRefused => 'El modelo se negó a responder.';

  @override
  String get aiFailMalformed =>
      'No se pudo leer la respuesta del modelo. Inténtalo de nuevo.';

  @override
  String get aiFailStopped => 'Detenido.';

  @override
  String aiFailOther(String reason) {
    return 'Algo salió mal: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'No hay hueco ese día para: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'En este dispositivo · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Nube · $model';
  }

  @override
  String get aiConsentTitle => '¿Enviar al modelo en la nube?';

  @override
  String get aiConsentBody =>
      'Estos elementos son privados. Solo se envían al modelo en la nube si se acepta, y únicamente para esta solicitud.';

  @override
  String get aiConsentWaiting => 'Esperando consentimiento';

  @override
  String get aiConsentLeftOut => 'Nunca se envía (no permitido)';

  @override
  String get aiConsentSend => 'Enviar';

  @override
  String get aiConsentWithout => 'Enviar sin estos';

  @override
  String get aiClassPublic => 'Público';

  @override
  String get aiClassPersonal => 'Personal';

  @override
  String get aiClassConfidential => 'Privado';

  @override
  String get aiClassRestricted => 'Salud o secreto';

  @override
  String get aiHistory => 'Historial';

  @override
  String get aiNoHistory => 'Aún no hay conversaciones.';

  @override
  String get navArchive => 'Archivo';

  @override
  String get navTrash => 'Papelera';

  @override
  String get shelfArchive => 'Archivar';

  @override
  String get shelfInside => 'Ver el contenido';

  @override
  String get shelfUnarchive => 'Desarchivar';

  @override
  String shelfArchived(String title) {
    return '“$title” archivado';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” ha vuelto';
  }

  @override
  String get shelfArchiveEmpty =>
      'No hay nada archivado. Archiva lo que ya terminaste: se guarda aparte, no se elimina.';

  @override
  String get shelfTrashEmpty => 'La papelera está vacía.';

  @override
  String get shelfAll => 'Todo';

  @override
  String get shelfTasks => 'Tareas';

  @override
  String get shelfLists => 'Listas';

  @override
  String get shelfEvents => 'Eventos';

  @override
  String get shelfDocuments => 'Documentos';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count más',
      one: 'y 1 más',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'en $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Archivado $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Enviado a la papelera $date';
  }

  @override
  String get shelfMoveToTrash => 'Mover a la papelera';

  @override
  String get shelfRestore => 'Restaurar';

  @override
  String shelfRestored(String title) {
    return '“$title” restaurado';
  }

  @override
  String get shelfDeleteForever => 'Eliminar para siempre';

  @override
  String get shelfDeleteTitle => '¿Eliminar definitivamente?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” y lo que lo acompaña se eliminarán definitivamente, en este dispositivo y en los demás. No se puede deshacer.';
  }

  @override
  String get shelfDeletedForever => 'Eliminado definitivamente';

  @override
  String get shelfEmptyTrash => 'Vaciar papelera';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0 de la papelera se eliminarán definitivamente, en este dispositivo y en los demás. No se puede deshacer.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos eliminados definitivamente',
      one: '1 elemento eliminado definitivamente',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Conservar los elementos de la papelera durante';

  @override
  String get shelfKeepHelp => 'Después se eliminan definitivamente.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Hasta que vacíe la papelera';

  @override
  String get shelfShowScheduled =>
      'Mostrar elementos archivados en el calendario y la cronología';

  @override
  String get shelfShowScheduledHelp =>
      'Las tareas y eventos archivados que están programados conservan allí su lugar. Desactivado: se ocultan.';

  @override
  String get navAssistant => 'Asistente';

  @override
  String get aiChatHint =>
      'Pregunta sobre tus planes y documentos, o pide un cambio';

  @override
  String get aiChatSend => 'Enviar';

  @override
  String get aiNewChat => 'Chat nuevo';

  @override
  String get aiChatIntro =>
      'Pregunta sobre tus tareas, eventos y documentos de todos tus espacios. El asistente también puede proponer cambios en las tareas de tu espacio personal. Nada cambia hasta que se apruebe.';

  @override
  String get aiNotAvailable =>
      'El asistente no está disponible en esta versión de la app.';

  @override
  String get aiSettingsMenu => 'Ajustes del asistente';

  @override
  String get aiYou => 'Tú';

  @override
  String get aiDeleteSession => 'Eliminar la conversación';

  @override
  String get aiSessionDeleted => 'Conversación movida a la papelera';

  @override
  String get aiAskTitle => 'Preguntar sobre este documento';

  @override
  String get aiAskHint => 'Tu pregunta';

  @override
  String get aiAsk => 'Preguntar';

  @override
  String get aiSettingsHint =>
      'Modelos en este dispositivo, un modelo en la nube, las horas de un plan';

  @override
  String get aiLocalModels => 'Modelos en este dispositivo';

  @override
  String get aiRecommended => 'Recomendado';

  @override
  String get aiSlowHere => 'Lento en este dispositivo: no recomendado';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · unos $memory GB de memoria';
  }

  @override
  String get aiDownload => 'Descargar';

  @override
  String aiDownloading(int percent) {
    return 'Descargando… $percent%';
  }

  @override
  String get aiUse => 'Usar';

  @override
  String get aiInUse => 'En uso';

  @override
  String get aiDelete => 'Eliminar';

  @override
  String get aiOwnFile => 'Tu propio archivo';

  @override
  String get aiUseModelFile => 'Usar un archivo de modelo (GGUF)';

  @override
  String get aiModelFilePath => 'Ruta del archivo GGUF';

  @override
  String get aiSlowWarningTitle =>
      'Los modelos locales son lentos en los teléfonos';

  @override
  String get aiSlowWarningBody =>
      'En un teléfono, incluso el modelo más pequeño tarda unos 2 minutos en cargar y hasta varios minutos por respuesta. Un modelo en la nube con tu propia clave funciona mejor aquí. ¿Descargar de todos modos?';

  @override
  String get aiDownloadAnyway => 'Descargar de todos modos';

  @override
  String aiDownloadBody(String size) {
    return 'Se descargarán $size. Usa Wi-Fi si es posible.';
  }

  @override
  String get aiPreferred => 'Probar primero';

  @override
  String get aiEngineDevice => 'El modelo de este dispositivo';

  @override
  String get aiEngineCloud => 'El modelo en la nube';

  @override
  String get aiCloud => 'Modelo en la nube';

  @override
  String get aiCloudOn => 'Usar un modelo en la nube';

  @override
  String get aiCloudOnHint =>
      'Desactivado por defecto. Los elementos privados solo se envían con tu consentimiento; los datos de salud, nunca.';

  @override
  String get aiProvider => 'Proveedor';

  @override
  String get aiAddress => 'Dirección (https://…)';

  @override
  String get aiKey => 'Clave de API';

  @override
  String get aiKeySaved => 'Hay una clave guardada para este proveedor';

  @override
  String get aiNoKey => 'No hay clave guardada para este proveedor';

  @override
  String get aiSaveKey => 'Guardar la clave';

  @override
  String get aiForgetKey => 'Olvidar la clave';

  @override
  String get aiModel => 'Modelo';

  @override
  String get aiLoadModels => 'Cargar los modelos';

  @override
  String get aiCap => 'Límite mensual de tokens (vacío: sin límite)';

  @override
  String aiUsed(int count) {
    return '$count tokens usados este mes';
  }

  @override
  String get aiHours => 'Horas de un plan del día';

  @override
  String get aiFrom => 'Desde';

  @override
  String get aiTo => 'Hasta';

  @override
  String get aiLanguage => 'Idioma de los planes';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Guardado';

  @override
  String aiModelsFailed(String reason) {
    return 'No se pudieron cargar los modelos: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Error en la descarga: $reason';
  }

  @override
  String get aiNotGguf => 'Este no es un archivo de modelo GGUF.';

  @override
  String get extraOtherTimes => 'Otros horarios';

  @override
  String get extraNone => 'Sin otros horarios';

  @override
  String get extraAdd => 'Añadir otro horario…';

  @override
  String extraAddTitle(String title) {
    return 'Otro horario para $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Cambiar este horario de $title';
  }

  @override
  String get extraChange => 'Cambiar este horario…';

  @override
  String get extraEditRepeat => 'Editar esta repetición…';

  @override
  String get extraRemove => 'Quitar este horario';

  @override
  String get extraRemoveAll => 'Quitar todos estos horarios';

  @override
  String extraRemoveTooltip(String what) {
    return 'Quitar $what';
  }

  @override
  String get extraAnother => 'Otro horario';

  @override
  String get extraMove => 'Mover este horario…';

  @override
  String get extraUndoChange => 'Deshacer el cambio de este horario';

  @override
  String aiTerms(String provider) {
    return 'Cómo usa $provider tus datos (sus condiciones)';
  }

  @override
  String get aiTermsCopied => 'Enlace copiado: ábrelo en el navegador';

  @override
  String get calScheduleEvent => 'Programar aquí un evento…';

  @override
  String get calPickEvent => '¿Qué evento programar?';

  @override
  String get calFilterTitle => 'Filtrar por título';

  @override
  String get calNoTasks => 'Aún no hay tareas.';

  @override
  String get calNoEvents =>
      'No hay ningún evento para programar. Un evento cancelado debe reactivarse primero.';

  @override
  String get calNoMatch => 'Sin coincidencias.';

  @override
  String spSpaceNow(String name) {
    return 'Espacio: $name';
  }

  @override
  String get spCollapse => 'Contraer los espacios';

  @override
  String get docToolColor => 'Color del texto';

  @override
  String get docToolHighlight => 'Resaltado';

  @override
  String get docColorNone => 'Sin color';

  @override
  String get docHighlightNone => 'Sin resaltado';

  @override
  String get colRed => 'Rojo';

  @override
  String get colOrange => 'Naranja';

  @override
  String get colGreen => 'Verde';

  @override
  String get colBlue => 'Azul';

  @override
  String get colPurple => 'Morado';

  @override
  String get colGrey => 'Gris';

  @override
  String get colYellow => 'Amarillo';

  @override
  String get colPink => 'Rosa';

  @override
  String get docKeepReading => 'Seguir leyendo';

  @override
  String get docAdd => 'Añadir';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get languageSystemHint =>
      'Usa el idioma de este dispositivo si LifeFlow lo tiene, y si no, inglés.';

  @override
  String get languageChoose => 'Elegir un idioma';

  @override
  String get languageNote =>
      'Algunas partes de la app aún no están traducidas y siguen en inglés.';

  @override
  String get docViewAs => 'Ver como';

  @override
  String get docViewList => 'Lista';

  @override
  String get docViewGrid => 'Cuadrícula';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subdocumentos',
      one: '1 subdocumento',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Subir un nivel';

  @override
  String get docGridFolderEmpty => 'No hay subdocumentos aquí.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Añadir un PDF';

  @override
  String get docAddPdfHint => 'Un documento con el archivo dentro';

  @override
  String docNotPdf(String name) {
    return '$name no es un archivo PDF.';
  }

  @override
  String get docPdfNotAttached =>
      'El documento se creó, pero no se pudo incluir el PDF.';

  @override
  String get docOpenLinked => 'Abrir';

  @override
  String get docPreviewEmpty => 'Este documento está vacío.';

  @override
  String get docPreviewMore => 'El documento continúa.';

  @override
  String get docPreviewOpenHint =>
      'Ábrelo para leerlo completo, o sigue leyendo aquí.';

  @override
  String get spExpand => 'Mostrar los espacios';

  @override
  String get calDoneReopens => 'Hecho · al programarlo se reabre';

  @override
  String get calCancelledEvent => 'Cancelado · reactívalo primero';
}
