// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get profiles => 'Perfis';

  @override
  String get couldNotLoadProfiles => 'Não foi possível carregar os perfis.';

  @override
  String get profilesOnThisDevice => 'Perfis neste dispositivo';

  @override
  String get active => 'Ativo';

  @override
  String get signInToOpen => 'Entre para abrir';

  @override
  String get switchLabel => 'Alternar';

  @override
  String deleteValue(Object value) {
    return 'Excluir \"$value\"?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleteProfile => 'Excluir perfil';

  @override
  String get loadingProfiles => 'Carregando perfis';

  @override
  String deleteValue2(Object value) {
    return 'Excluir $value';
  }

  @override
  String get appearance => 'Aparência';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get settings => 'Configurações';

  @override
  String get tasks => 'Tarefas';

  @override
  String get movingATaskWithSubtasksTo =>
      'Mover para a lixeira uma tarefa com subtarefas';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'As subtarefas mantidas sobem um nível.';

  @override
  String get thisSettingCouldNotBeLoaded =>
      'Não foi possível carregar esta configuração.';

  @override
  String get askEveryTime => 'Perguntar sempre';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Mover também as subtarefas para a lixeira';

  @override
  String get keepTheSubtasks => 'Manter as subtarefas';

  @override
  String get about => 'Sobre';

  @override
  String get openSourceLicenses => 'Licenças de código aberto';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'As licenças dos softwares com que o LifeFlow é construído.';

  @override
  String get calendar => 'Calendário';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'Não foi possível carregar estas configurações.';

  @override
  String get weekStartsOn => 'A semana começa em';

  @override
  String get monday => 'Segunda-feira';

  @override
  String get sunday => 'Domingo';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Novas repetições mensais em um mês sem esse dia';

  @override
  String get forExampleThe31stInApril =>
      'Por exemplo, dia 31 em abril. As repetições existentes mantêm a escolha feita.';

  @override
  String get skipThatMonth => 'Pular esse mês';

  @override
  String get useTheLastDayOfThe => 'Usar o último dia do mês';

  @override
  String get mostItemsInOneView => 'Máximo de itens em uma visualização';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Maior intervalo em dias';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Lembretes';

  @override
  String get theReminderStatusCouldNotBe =>
      'Não foi possível ler o estado dos lembretes.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Este dispositivo não exibe lembretes.';

  @override
  String get notificationsAreOffForLifeflow =>
      'As notificações do LifeFlow estão desativadas';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Ative o LifeFlow nas configurações de notificação do sistema para ver os lembretes.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Os lembretes não aparecem até serem permitidos.';

  @override
  String get allow => 'Permitir';

  @override
  String get remindersAreOn => 'Os lembretes estão ativados';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Os lembretes podem chegar com alguns minutos de atraso';

  @override
  String get allowExactRemindersToGetThem =>
      'Permita lembretes exatos para recebê-los no minuto certo.';

  @override
  String get save => 'Salvar';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'De $min a $max';
  }

  @override
  String get account => 'Conta';

  @override
  String get signOut => 'Sair';

  @override
  String get signIn => 'Entrar';

  @override
  String get signInIsNotConfiguredIn =>
      'O login não está configurado nesta versão.';

  @override
  String get signOut2 => 'Sair?';

  @override
  String get moveYourDataToThisAccount => 'Mover os dados para esta conta?';

  @override
  String get newSpace => 'Novo espaço';

  @override
  String get moveMyData => 'Mover meus dados';

  @override
  String get orUseEmail => 'ou usar e-mail';

  @override
  String get signingIn => 'Entrando';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get yourData => 'Seus dados';

  @override
  String get exportThisProfile => 'Exportar este perfil';

  @override
  String get restoreFromAFile => 'Restaurar de um arquivo';

  @override
  String get undoLastRestore => 'Desfazer última restauração';

  @override
  String get exportThisProfile2 => 'Exportar este perfil?';

  @override
  String get exportLabel => 'Exportar';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Este arquivo é diferente deste perfil';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Somente no arquivo: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Somente neste dispositivo: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Substituir tudo';

  @override
  String get merge => 'Mesclar';

  @override
  String get useTheNewerVersion => 'Usar a versão mais recente';

  @override
  String get addWhatIsOnlyInThe => 'Adicionar o que só existe no arquivo';

  @override
  String get someSubtasksWouldNotFit => 'Algumas subtarefas não caberiam';

  @override
  String get keepThisDeviceSParents => 'Manter os itens pai deste dispositivo';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'Há uma sessão de foco em andamento';

  @override
  String get endItFirstOnlyOneSession =>
      'Encerre-a primeiro: só pode haver uma sessão por vez.';

  @override
  String get openIt => 'Abrir';

  @override
  String get endTheSession => 'Encerrar a sessão?';

  @override
  String get keepGoing => 'Continuar';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Cronômetro';

  @override
  String get countsUpUntilYouEndIt => 'Conta até ser encerrado.';

  @override
  String get start => 'Iniciar';

  @override
  String get focus => 'Foco';

  @override
  String get timeIsUp => 'O tempo acabou';

  @override
  String get paused => 'Pausado';

  @override
  String focusedValue(Object value) {
    return 'Foco: $value';
  }

  @override
  String get end => 'Encerrar';

  @override
  String get cancelTheSession => 'Cancelar a sessão?';

  @override
  String get nothingIsRecorded => 'Nada será registrado.';

  @override
  String get keepIt => 'Manter';

  @override
  String get cancelIt => 'Cancelar sessão';

  @override
  String get cancelSession => 'Cancelar sessão';

  @override
  String get yourStopwatchIsStillRunning =>
      'O cronômetro ainda está em andamento';

  @override
  String get endNow => 'Encerrar agora';

  @override
  String get resume => 'Retomar';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'O pomodoro terminou com o LifeFlow fechado';

  @override
  String get discard => 'Descartar';

  @override
  String get countUntilNow => 'Contar até agora';

  @override
  String get countUntilItEnded => 'Contar até o fim';

  @override
  String get aFocusSessionCouldNotBe =>
      'Não foi possível recuperar uma sessão de foco';

  @override
  String get minutes => 'Minutos';

  @override
  String get close => 'Fechar';

  @override
  String get endFocus => 'Encerrar foco';

  @override
  String get changeAClosedPeriod => 'Alterar um período encerrado?';

  @override
  String get changeIt => 'Alterar';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Hábito e meta: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Não foi possível carregar esta tarefa.';

  @override
  String get thisTaskNoLongerExists => 'Esta tarefa não existe mais.';

  @override
  String get trackAsAHabit => 'Acompanhar como hábito';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Cada período é salvo como cumprido ou perdido (ou alcançado, com uma meta).';

  @override
  String get habitsUsuallyRepeat => 'Hábitos geralmente se repetem';

  @override
  String get withoutARepeatThisHabitHas =>
      'Sem repetição, este hábito tem um só período.';

  @override
  String get everyDay => 'Todos os dias';

  @override
  String get addATargetToMeasureProgress =>
      'Adicione uma meta para medir o progresso.';

  @override
  String get iTickIt => 'Eu marco';

  @override
  String get fromMeasurements => 'A partir de medições';

  @override
  String get add => 'Adicionar';

  @override
  String get noRunningPeriod => 'Nenhum período em andamento';

  @override
  String get addAPastValue => 'Adicionar um valor passado';

  @override
  String get noEndedPeriodsYet => 'Nenhum período encerrado ainda.';

  @override
  String get noMeasurementsYet => 'Nenhuma medição ainda.';

  @override
  String get correct => 'Corrigir…';

  @override
  String get withdraw => 'Retirar';

  @override
  String get theDayItCountsFor => 'O dia a que se refere';

  @override
  String get target => 'Meta';

  @override
  String get loading => 'Carregando';

  @override
  String get removeTarget => 'Remover meta';

  @override
  String get currentStreak => 'Sequência atual';

  @override
  String get last30Days => 'Últimos 30 dias';

  @override
  String get allTime => 'Todo o período';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Ações para o valor $value de $value2';
  }

  @override
  String get correctTheValue => 'Corrigir o valor';

  @override
  String get value2 => 'Valor';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get unit => 'Unidade';

  @override
  String get eachPeriodCountsThe => 'Cada período conta o';

  @override
  String get goals => 'Objetivos';

  @override
  String get archived => 'Arquivados';

  @override
  String get trash => 'Lixeira';

  @override
  String get couldNotLoadTheGoals => 'Não foi possível carregar os objetivos.';

  @override
  String get restore => 'Restaurar';

  @override
  String get edit => 'Editar…';

  @override
  String get markAsDone => 'Marcar como concluído';

  @override
  String get markAsActive => 'Marcar como ativo';

  @override
  String get archive => 'Arquivar';

  @override
  String get unarchive => 'Desarquivar';

  @override
  String get moveToTrash => 'Mover para a lixeira';

  @override
  String get thisGoalIsInTheTrash =>
      'Este objetivo está na lixeira ou não existe mais.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Arquivado: desarquive para alterar.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Com marcos, o progresso conta os marcos concluídos.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Sem marcos. Sem eles, o progresso vem das tarefas e dos hábitos vinculados.';

  @override
  String dueValue(Object value) {
    return 'Prazo: $value';
  }

  @override
  String get remove => 'Remover';

  @override
  String get addMilestone => 'Adicionar marco';

  @override
  String get nothingLinkedYet => 'Nada vinculado ainda.';

  @override
  String get linkATaskOrHabit => 'Vincular tarefa ou hábito';

  @override
  String get linkAnEvent => 'Vincular evento';

  @override
  String goalsForTitle(Object title) {
    return 'Objetivos de $title';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Nenhum objetivo ainda. Adicione um na aba Objetivos.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Objetivo';

  @override
  String get project => 'Projeto';

  @override
  String get newGoalOrProject => 'Novo objetivo ou projeto';

  @override
  String get loadingGoals => 'Carregando objetivos';

  @override
  String progressValue(Object value) {
    return 'Progresso: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Ações para $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Ações para o marco $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Limpar $label';
  }

  @override
  String get title => 'Título';

  @override
  String get descriptionOptional => 'Descrição (opcional)';

  @override
  String get targetDate => 'Data-alvo';

  @override
  String get due => 'Prazo';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '\"$title\" foi movido para a lixeira. As tarefas e os eventos dele foram mantidos.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Evento salvo, mas os lembretes não: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Evento movido para a lixeira.';

  @override
  String get allDayAllDayEventsNever =>
      'Dia inteiro. Eventos de dia inteiro nunca contam como sobrepostos.';

  @override
  String get noCalendar => 'Sem calendário';

  @override
  String get undo => 'Desfazer';

  @override
  String get locationOptional => 'Local (opcional)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Agendamento: $taskTitle';
  }

  @override
  String get removeSchedule => 'Remover agendamento';

  @override
  String get calendars => 'Calendários';

  @override
  String get couldNotLoadTheCalendars =>
      'Não foi possível carregar os calendários.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Nenhum calendário ainda. Os eventos também podem ficar sem calendário.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Mover \"$name\" para a lixeira?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Os eventos permanecem, sem calendário.';

  @override
  String get newCalendar => 'Novo calendário';

  @override
  String editName(Object name) {
    return 'Editar $name';
  }

  @override
  String get editCalendar => 'Editar calendário';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Mover $name para a lixeira';
  }

  @override
  String get name => 'Nome';

  @override
  String get timeZone => 'Fuso horário';

  @override
  String get repeat => 'Repetir';

  @override
  String get every => 'A cada';

  @override
  String get withNoDayChosenItRepeats =>
      'Sem dia escolhido, repete no dia da semana do início.';

  @override
  String get lastDate => 'Última data';

  @override
  String get thisDevice => 'Este dispositivo';

  @override
  String get custom => 'Personalizado…';

  @override
  String get atADateAndTime => 'Em uma data e hora…';

  @override
  String get addReminder => 'Adicionar lembrete';

  @override
  String get setADateToBeReminded =>
      'Defina uma data para ser lembrado antes dela.';

  @override
  String get remindBefore => 'Lembrar antes';

  @override
  String labelTime(Object label) {
    return 'Horário de $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Remover horário de $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Remover $label';
  }

  @override
  String get number => 'Número';

  @override
  String get times => 'Vezes';

  @override
  String get search => 'Pesquisar';

  @override
  String get remindAt => 'Lembrar em';

  @override
  String get openNavigationMenu => 'Abrir menu de navegação';

  @override
  String storageWarningMessage(Object message) {
    return 'Aviso de armazenamento. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'Em ambos, mas diferentes: $differing (mais recentes no arquivo: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Este perfil passa a ser exatamente o arquivo. Os itens que só existem neste dispositivo vão para a lixeira.';

  @override
  String get restoreMergeHint =>
      'Mantém os dados deste dispositivo e traz do arquivo o que for escolhido abaixo.';

  @override
  String get restoreNewerHint =>
      'Para itens que existem nos dois, mantém o alterado mais recentemente.';

  @override
  String get restoreUndoHint =>
      'Os dados atuais são mantidos, então é possível desfazer esta restauração depois.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Foco de $duration. Ao salvar, o tempo trabalhado é registrado, mas a tarefa não é concluída.';
  }

  @override
  String get timeIsUpLower => 'o tempo acabou';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Foco: $what, $time. Abrir';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Foco: $what, $time, pausado. Abrir';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · pausado';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes minutos. Como salvar?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Ela foi mantida como estava armazenada e nada foi registrado ($reason). É possível iniciar uma nova sessão.';
  }

  @override
  String get eventRepeatHint =>
      'As alterações aqui valem para todas as repetições deste evento. Para alterar só uma, use as ações dela no calendário.';

  @override
  String get closedPeriodContent =>
      'Este período terminou e o resultado está salvo. A alteração será avaliada com a meta que ele tinha e será registrada.';

  @override
  String goalUnlink(Object item) {
    return 'Desvincular $item';
  }

  @override
  String get goalUnlinkItem => 'item';

  @override
  String drawerProfileLabel(Object name) {
    return 'Perfil: $name. Abrir perfis';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Perfil: $name, $status. Abrir perfis';
  }

  @override
  String get ovEmpty =>
      'Nenhuma tarefa ainda. Use o botão + para adicionar a primeira.';

  @override
  String get ovLoading => 'Carregando tarefas';

  @override
  String get ovLoadError => 'Não foi possível carregar as tarefas.';

  @override
  String get ovNotInAList => 'Fora de uma lista';

  @override
  String get ovAddMenu => 'Adicionar';

  @override
  String get ovCloseAddMenu => 'Fechar o menu de adicionar';

  @override
  String get ovAddTask => 'Adicionar tarefa';

  @override
  String get ovNewList => 'Nova lista';

  @override
  String get ovNewEvent => 'Novo evento';

  @override
  String get ovNewTask => 'Nova tarefa';

  @override
  String get ovNewSubtask => 'Nova subtarefa';

  @override
  String get ovRenameTask => 'Renomear tarefa';

  @override
  String get ovRenameList => 'Renomear lista';

  @override
  String get ovRename => 'Renomear';

  @override
  String get ovFocus => 'Foco…';

  @override
  String get ovSchedule => 'Agendar…';

  @override
  String get ovHabitAndTarget => 'Hábito e meta…';

  @override
  String get ovGoals => 'Objetivos…';

  @override
  String get ovAddSubtask => 'Adicionar subtarefa';

  @override
  String get ovAddEvent => 'Adicionar evento';

  @override
  String get ovColour => 'Cor…';

  @override
  String get ovMoveUp => 'Mover para cima';

  @override
  String get ovMoveDown => 'Mover para baixo';

  @override
  String get ovIndent => 'Tornar subtarefa da tarefa acima';

  @override
  String get ovOutdent => 'Subir um nível';

  @override
  String get ovMoveToList => 'Mover para a lista…';

  @override
  String get ovMoveToListTitle => 'Mover para a lista';

  @override
  String get ovNoList => 'Sem lista';

  @override
  String get ovColourTitle => 'Cor';

  @override
  String get ovNoColour => 'Sem cor';

  @override
  String get ovColorRed => 'Vermelho';

  @override
  String get ovColorOrange => 'Laranja';

  @override
  String get ovColorAmber => 'Âmbar';

  @override
  String get ovColorOlive => 'Oliva';

  @override
  String get ovColorGreen => 'Verde';

  @override
  String get ovColorTeal => 'Verde-azulado';

  @override
  String get ovColorCyan => 'Ciano';

  @override
  String get ovColorBlue => 'Azul';

  @override
  String get ovColorIndigo => 'Índigo';

  @override
  String get ovColorPurple => 'Roxo';

  @override
  String get ovColorPink => 'Rosa';

  @override
  String get ovColorBrown => 'Marrom';

  @override
  String ovComplete(Object title) {
    return 'Concluir $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Marcar como não concluída: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Concluída a partir de medições: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Expandir $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Recolher $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Arraste $title para mover';
  }

  @override
  String ovListTrashed(Object title) {
    return '\"$title\" foi movida para a lixeira com suas tarefas e eventos.';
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
      other: '$count itens',
      one: '1 item',
      zero: 'Vazia',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Linha do tempo';

  @override
  String get tlGoToToday => 'Ir para hoje';

  @override
  String get tlAllDay => 'Dia inteiro';

  @override
  String get tlNothingPlanned =>
      'Nada planejado ainda. As tarefas e os eventos planejados aparecem aqui.';

  @override
  String get tlNothingThisDay => 'Nada planejado.';

  @override
  String get tlShowMonth => 'Mostrar o calendário do mês';

  @override
  String get tlHideMonth => 'Ocultar o calendário do mês';

  @override
  String get tlTruncated => 'Nem tudo é exibido';

  @override
  String get tlTruncatedHint =>
      'Há mais itens do que o limite em Configurações → Calendário.';

  @override
  String get tlLoading => 'Carregando a linha do tempo';

  @override
  String tlOverdue(int count) {
    return 'Atrasadas ($count)';
  }

  @override
  String get tlShowOverdue => 'Mostrar as tarefas atrasadas';

  @override
  String get tlHideOverdue => 'Ocultar as tarefas atrasadas';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Dia';

  @override
  String get calWeek => 'Semana';

  @override
  String get calMonth => 'Mês';

  @override
  String get calYear => 'Ano';

  @override
  String get calGoToToday => 'Ir para hoje';

  @override
  String get calPrevious => 'Anterior';

  @override
  String get calNext => 'Próximo';

  @override
  String get calZoomIn => 'Aumentar zoom';

  @override
  String get calZoomOut => 'Diminuir zoom';

  @override
  String get calShowNight => 'Mostrar as horas da noite';

  @override
  String get calHideNight => 'Ocultar as horas da noite';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to oculto. Mostrar';
  }

  @override
  String get calOpenTimeline => 'Abrir a Linha do tempo';

  @override
  String get calMore => 'Mais';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get calManageCalendars => 'Gerenciar calendários';

  @override
  String get calNewEvent => 'Novo evento';

  @override
  String get calNewTask => 'Nova tarefa';

  @override
  String get calScheduleTask => 'Agendar uma tarefa aqui…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date às $time';
  }

  @override
  String get calPickTask => 'Agendar qual tarefa?';

  @override
  String get calNoUnscheduled => 'Todas as tarefas abertas já têm agendamento.';

  @override
  String get calNow => 'Agora';

  @override
  String get calLoading => 'Carregando o calendário';

  @override
  String get calLoadError => 'Não foi possível carregar o calendário.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
      zero: 'nada planejado',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Horas da noite';

  @override
  String get calNightHoursHint =>
      'Ocultas nas grades de dia e semana até serem exibidas.';

  @override
  String calNightFrom(Object time) {
    return 'De $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Até $time';
  }

  @override
  String get navOverview => 'Visão geral';

  @override
  String get navTimeline => 'Linha do tempo';

  @override
  String get navCalendar => 'Calendário';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get navFocus => 'Foco';

  @override
  String get fsToday => 'Hoje';

  @override
  String get fsLast7 => 'Últimos 7 dias';

  @override
  String get fsAllTime => 'Tudo';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      one: '1 sessão',
      zero: 'Nenhuma sessão',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'Os últimos 14 dias';

  @override
  String get fsByTask => 'Por tarefa';

  @override
  String get fsNoTask => 'Foco sem tarefa';

  @override
  String get fsGoneTask => 'Uma tarefa excluída';

  @override
  String fsLastDay(String date) {
    return 'Última: $date';
  }

  @override
  String get fsEmpty =>
      'Nenhuma sessão de foco foi contada ainda. Comece uma com o botão do cronômetro e salve-a no fim.';

  @override
  String get fsStart => 'Iniciar uma sessão de foco';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Menos de um minuto';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Foco nesta tarefa';

  @override
  String get fsTaskNone => 'Ainda não foi contado foco nesta tarefa.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time por sessão em média';
  }

  @override
  String get fsRecent => 'Sessões recentes';

  @override
  String continueWithProvider(String provider) {
    return 'Continuar com $provider';
  }

  @override
  String get createAccount => 'Criar uma conta';

  @override
  String get createAccountButton => 'Criar conta';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String get yourName => 'Seu nome';

  @override
  String get confirmPassword => 'Confirme a senha';

  @override
  String get newPassword => 'Nova senha';

  @override
  String passwordHint(int count) {
    return 'Pelo menos $count caracteres';
  }

  @override
  String passwordTooShort(int count) {
    return 'Use pelo menos $count caracteres.';
  }

  @override
  String get passwordsDiffer => 'As duas senhas não são iguais.';

  @override
  String get enterValidEmail => 'Digite um endereço de e-mail válido.';

  @override
  String get emailCodeTitle => 'Digite o código';

  @override
  String codeSentConfirm(String email) {
    return 'Enviamos um código de 6 dígitos para $email para confirmar a nova conta. Se este e-mail já tem uma conta, nenhum código chega: entre, ou redefina a senha dela.';
  }

  @override
  String codeSentReset(String email) {
    return 'Se $email tiver uma conta, um código de 6 dígitos para escolher uma nova senha está a caminho.';
  }

  @override
  String get checkSpam =>
      'Não chegou? Veja a pasta de spam ou envie um novo código.';

  @override
  String get emailCode => 'Código de 6 dígitos';

  @override
  String get enterSixDigits => 'Digite os 6 dígitos do e-mail.';

  @override
  String get sendNewCode => 'Enviar um novo código';

  @override
  String get newCodeSent => 'Um novo código está a caminho.';

  @override
  String get confirmAndSignIn => 'Confirmar e entrar';

  @override
  String get resetPasswordTitle => 'Redefinir a senha';

  @override
  String get resetPasswordIntro =>
      'Digite o e-mail da sua conta. Enviaremos um código para você escolher uma nova senha.';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get savePasswordAndSignIn => 'Salvar e entrar';

  @override
  String get passwordChanged => 'Senha alterada. Você entrou.';

  @override
  String get accountCreated => 'Conta criada. Você entrou.';

  @override
  String get authWrongCode => 'O código está errado ou expirou. Envie um novo.';

  @override
  String get authTooMany =>
      'Tentativas demais. Tente novamente em alguns minutos.';

  @override
  String get authWeakPassword =>
      'Esta senha é fraca demais. Use uma mais longa, com letras e números.';

  @override
  String get authAccountExists =>
      'Já existe uma conta com este e-mail. Entre, ou redefina a senha dela.';

  @override
  String get authInvalidEmail => 'Este endereço de e-mail não pode ser usado.';

  @override
  String get apCompleteButton => 'Caixa de concluir nos itens';

  @override
  String get apCompleteButtonHint =>
      'Na visão geral, na linha do tempo e no calendário. Desligada: marque um item como concluído no menu de opções.';

  @override
  String get itMarkCompleted => 'Marcar como concluído';

  @override
  String get itMarkNotCompleted => 'Marcar como não concluído';

  @override
  String tpColourFromRoot(String title) {
    return 'Igual a $title';
  }

  @override
  String get placeSection => 'Local';

  @override
  String get placeNameHint => 'Por exemplo: Prédio A';

  @override
  String get placeDetail => 'Detalhes';

  @override
  String get placeDetailHint => 'Por exemplo: portão B, 10.º andar, sala 1016';

  @override
  String get placePoint => 'Ponto no mapa';

  @override
  String get placePointHint =>
      'Cole um link de mapa ou digite 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'No mapa em $point';
  }

  @override
  String get placeNotFound =>
      'Nenhum ponto de mapa neste texto. Cole um link de mapa ou dois números.';

  @override
  String get placeReadShortLink => 'Ler este link curto';

  @override
  String get placeShortLinkFailed =>
      'Não foi possível ler este link curto. Abra-o no navegador e copie o endereço completo.';

  @override
  String get placeAdd => 'Adicionar um local';

  @override
  String get placeEdit => 'Alterar o local';

  @override
  String get placeRemove => 'Remover';

  @override
  String get placeOpenMap => 'Abrir no mapa';

  @override
  String get linksSection => 'Links';

  @override
  String get linkAdd => 'Adicionar um link';

  @override
  String get linkEdit => 'Alterar o link';

  @override
  String get linkRemove => 'Remover o link';

  @override
  String get linkUrl => 'Endereço web';

  @override
  String get linkTitle => 'Título (opcional)';

  @override
  String get linkInvalid => 'Digite um endereço web, como https://example.com.';

  @override
  String get linkOpenFailed => 'Não foi possível abrir.';

  @override
  String get docLinkOne => 'Vincular um documento';

  @override
  String docUnlinkFrom(String title) {
    return 'Remover o vínculo com $title';
  }

  @override
  String get clSection => 'Lista de verificação';

  @override
  String clForDate(String date) {
    return 'Lista para $date';
  }

  @override
  String get clForThisTime => 'Lista para esta vez';

  @override
  String get clAddHint => 'Adicionar um item';

  @override
  String get clAdd => 'Adicionar';

  @override
  String get clEdit => 'Alterar o item';

  @override
  String clRemove(String text) {
    return 'Remover $text';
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
      'Marcada a cada vez: abra uma vez na Linha do tempo ou no Calendário. As alterações aqui valem para todas as vezes.';

  @override
  String get clOwnNote => 'Esta vez tem uma lista própria.';

  @override
  String get clFollowNote =>
      'A lista da tarefa, marcada para esta vez. Uma alteração aqui vale só para esta vez.';

  @override
  String get clEmptyOwn => 'Nada na lista para esta vez.';

  @override
  String get clCopyEarlier => 'Copiar a lista de uma vez anterior…';

  @override
  String get clEarlierTitle => 'Copiar qual lista?';

  @override
  String get clNoEarlier => 'Nenhuma outra vez tem ainda uma lista própria.';

  @override
  String get clAnotherTime => 'Outra vez';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Ações da lista';

  @override
  String clTooMany(int max) {
    return 'Uma lista tem no máximo $max itens.';
  }

  @override
  String get filesSection => 'Arquivos';

  @override
  String get filesAdd => 'Adicionar um arquivo ou uma imagem';

  @override
  String get filesRemove => 'Remover o arquivo';

  @override
  String filesAlready(String name) {
    return '$name já está aqui.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · em outro dispositivo';
  }

  @override
  String get filesElsewhereShort => 'Em outro dispositivo';

  @override
  String get filesUnreadableShort => 'Não pode ser lido';

  @override
  String get filesOnThisDevice =>
      'Os arquivos ficam no dispositivo onde foram adicionados; os outros mostram os nomes.';

  @override
  String get tvScope => 'As alterações valem para';

  @override
  String get tvEveryTime => 'Todas as vezes';

  @override
  String get tvThisRepeat => 'Esta repetição';

  @override
  String tvOnlyDate(String date) {
    return 'Só $date';
  }

  @override
  String get tvOnlyThisTime => 'Só esta vez';

  @override
  String get tvFromTask => 'Como na tarefa';

  @override
  String get tvFromRepeat => 'Como em todas as vezes desta repetição';

  @override
  String get tvSetHere => 'Alterado aqui';

  @override
  String get tvClear => 'Remover esta alteração';

  @override
  String get tvChooseSubtasks => 'Escolher as subtarefas…';

  @override
  String get tvSubtasksTitle => 'Subtarefas destas vezes';

  @override
  String get tvAllSubtasks => 'Todas as subtarefas';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown de $total subtarefas';
  }

  @override
  String get clRepeatOwnNote =>
      'Cada vez desta repetição começa por esta lista.';

  @override
  String get clRepeatFollowNote =>
      'A lista da tarefa. Uma alteração aqui vale para todas as vezes desta repetição.';

  @override
  String get clFollowRepeatNote =>
      'A lista desta repetição, marcada para esta vez. Uma alteração aqui vale só para esta vez.';

  @override
  String get lockTitle => 'Bloquear as subtarefas';

  @override
  String get lockHint =>
      'Elas mantêm o lugar na Visão geral: sem arrastar nem mover.';

  @override
  String get lockLock => 'Bloquear as subtarefas';

  @override
  String get lockUnlock => 'Desbloquear as subtarefas';

  @override
  String subtreeCount(int done, int total) {
    return '$done de $total subtarefas';
  }

  @override
  String subtreeRemove(String title) {
    return 'Tirar $title desta vez';
  }

  @override
  String get timePageTitle => 'Esta vez';

  @override
  String get timeOpenDetails => 'Detalhes desta vez';

  @override
  String get timeOpenWholeTask => 'Ver a tarefa inteira';

  @override
  String get timeOpenWholeEvent => 'Ver o evento inteiro';

  @override
  String get timeRenameThis => 'Renomear esta vez';

  @override
  String get timeChangePlaceThis => 'Mudar o local desta vez';

  @override
  String get timeUndoThis => 'Desfazer as alterações desta vez';

  @override
  String timeRenamedFrom(String title) {
    return 'Só desta vez; o evento se chama $title';
  }

  @override
  String get timeOnce => 'Uma vez';

  @override
  String get timeRepeats => 'Repete';

  @override
  String get timeExtra => 'Outra vez';

  @override
  String get timeMoved => 'Movido';

  @override
  String get timeCancelled => 'Cancelado';

  @override
  String get evNotesFromEvent => 'Como no evento';

  @override
  String get apWorkspace => 'Área de trabalho em janelas largas';

  @override
  String get apWorkspaceHint =>
      'Barra lateral e abas: telas, tarefas, vezes, eventos e documentos abrem em abas. Desligado: uma tela de cada vez.';

  @override
  String get wsOpenToSide => 'Abrir ao lado';

  @override
  String get wsMoveLeft => 'Mover para o painel à esquerda';

  @override
  String get wsMoveRight => 'Mover para o painel à direita';

  @override
  String get wsCloseOthers => 'Fechar as outras abas';

  @override
  String get wsQuickOpenHint =>
      'Ir para uma aba, tela, tarefa, evento, documento ou meta';

  @override
  String get wsQuickOpenNothing => 'Nada corresponde';

  @override
  String get wsEventGone => 'Este evento não existe mais.';

  @override
  String get stResults => 'Tarefas medidas';

  @override
  String get stSyncAssistant => 'Sincronização e assistente';

  @override
  String get apCardStyle => 'Cartões';

  @override
  String get apCardStyleHint =>
      'Como tarefas, eventos e listas mostram sua cor na visão geral e na linha do tempo.';

  @override
  String get apCardSideBar => 'Barra lateral';

  @override
  String get apCardFilled => 'Preenchido';

  @override
  String get calColours => 'Cores';

  @override
  String get calColoursHint =>
      'Sábado e domingo nos calendários e na linha do tempo, e os títulos dos dias da linha do tempo.';

  @override
  String get calSaturday => 'Sábado';

  @override
  String get calSunday => 'Domingo';

  @override
  String get calDayHeaders => 'Títulos dos dias na linha do tempo';

  @override
  String get calDayHeadersHint =>
      'Como o tema. Hoje, sábado e domingo mantêm a sua.';

  @override
  String get calColourNone => 'Nenhuma (como o tema)';

  @override
  String get cpHex => 'Código hex';

  @override
  String get cpSample => 'sáb. 12 · dom. 13';

  @override
  String get cpNone => 'Sem cor';

  @override
  String get cpUse => 'Usar';

  @override
  String get cpShade => 'Tom: saturação e brilho';

  @override
  String get cpHue => 'Matiz';

  @override
  String get docNewMindmap => 'Novo mapa mental';

  @override
  String get docNewFlowchart => 'Novo fluxograma';

  @override
  String get docNewSketch => 'Novo esboço';

  @override
  String get docNewFlashcards => 'Novos cartões';

  @override
  String docComingSoon(String what) {
    return '$what: chega numa versão futura.';
  }

  @override
  String get tlShowGrid => 'Ver como grade de horários';

  @override
  String get tlShowList => 'Ver como lista';

  @override
  String get tlSkipEmptyDays => 'Pular dias sem itens';

  @override
  String get tlShowEveryDay => 'Mostrar todos os dias';

  @override
  String get stLinkPreview => 'Um documento vinculado';

  @override
  String get stLinkPreviewHint =>
      'Tocar num link mostra o início do documento; depois abra-o ou continue lendo';

  @override
  String get stLinkPreviewSheet => 'Embaixo';

  @override
  String get stLinkPreviewPopup => 'Numa janela pop-up';

  @override
  String get docToolToggle => 'Recolhível (alternância)';

  @override
  String get docToggleOpen => 'Mostrar o conteúdo';

  @override
  String get docToggleClose => 'Ocultar o conteúdo';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count linhas',
      one: 'mais 1 linha',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Tarefa';

  @override
  String get addKindEvent => 'Evento';

  @override
  String get addNewSubtask => 'Nova subtarefa';

  @override
  String get addWhen => 'Quando';

  @override
  String get addStart => 'Início';

  @override
  String get addEnd => 'Fim';

  @override
  String get addDue => 'Prazo';

  @override
  String get addRepeat => 'Repetir';

  @override
  String get addFullPage => 'Abrir a página completa';

  @override
  String get addTitleNeeded => 'Digite um título.';

  @override
  String get addStartNeeded => 'Escolha quando começa.';

  @override
  String addSavedNotAll(String why) {
    return 'Foi adicionado, mas não tudo: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Escolher na grade de horários';

  @override
  String get whenOnFields => 'Escolher com os campos';

  @override
  String get gridSpansHint =>
      'Toque num horário livre para adicioná-lo. O primeiro é o horário dele; os outros são outras vezes.';

  @override
  String get gridZoneFirst =>
      'A grade usa o relógio deste aparelho: defina antes o fuso deste aparelho.';

  @override
  String spanRemove(String when) {
    return 'Remover $when';
  }

  @override
  String get itemTimes => 'Seus horários';

  @override
  String get itemTimesGrid => 'Grade';

  @override
  String get itemTimesList => 'Lista';

  @override
  String get itemTimesNone => 'Ainda não há nada planejado.';

  @override
  String get calPinDocument => 'Fixar um documento aqui';

  @override
  String get calPickDocument => 'Fixar qual documento?';

  @override
  String get calNoDocuments => 'Ainda não há documentos.';

  @override
  String pinToRead(String time) {
    return 'Para ler, $time';
  }

  @override
  String get pinRemove => 'Remover a fixação';

  @override
  String get pinOpen => 'Abrir o documento';

  @override
  String get navArrange => 'Organizar o menu';

  @override
  String get navArrangeSetting => 'A ordem e o que mostra, neste dispositivo';

  @override
  String get navArrangeTitle => 'Organizar o menu';

  @override
  String get navArrangeHint =>
      'Arraste pela alça para mudar a ordem; desmarque para ocultar. Só neste dispositivo.';

  @override
  String navArrangeDrag(String name) {
    return 'Arrastar $name';
  }

  @override
  String get navArrangeAlways => 'Sempre visível';

  @override
  String get navArrangeReset => 'Como no início';

  @override
  String get navArrangeDone => 'Concluído';

  @override
  String get docNewFolder => 'Nova pasta';

  @override
  String get docRenameFolder => 'Renomear pasta';

  @override
  String get docNotInFolder => 'Fora de pastas';

  @override
  String get docMoveToFolder => 'Mover para pasta…';

  @override
  String get docPickFolder => 'Para qual pasta?';

  @override
  String get docNoFolder => 'Nenhuma pasta';

  @override
  String docFolderTrashed(String title) {
    return '\"$title\" foi para a lixeira com os seus documentos.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documentos',
      one: '1 documento',
      zero: 'Vazia',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Ainda não há documentos nesta pasta.';

  @override
  String get mmUndo => 'Desfazer';

  @override
  String get mmRedo => 'Refazer';

  @override
  String get mmAddChild => 'Adicionar filho';

  @override
  String get mmAddSibling => 'Adicionar irmão';

  @override
  String get mmEdit => 'Editar texto';

  @override
  String get mmDelete => 'Excluir';

  @override
  String get mmDeleteNodeOnly => 'Excluir nó, manter filhos';

  @override
  String get mmDuplicate => 'Duplicar ramo';

  @override
  String get mmPromote => 'Subir um nível';

  @override
  String get mmDemote => 'Descer um nível';

  @override
  String get mmMoveUp => 'Mover para cima';

  @override
  String get mmMoveDown => 'Mover para baixo';

  @override
  String get mmCollapse => 'Recolher';

  @override
  String get mmExpand => 'Expandir';

  @override
  String get mmExpandAll => 'Expandir tudo';

  @override
  String get mmCollapseAll => 'Recolher tudo';

  @override
  String get mmFocusBranch => 'Focar no ramo';

  @override
  String get mmShowWholeMap => 'Mostrar o mapa todo';

  @override
  String get mmFitToScreen => 'Ajustar à tela';

  @override
  String get mmCenterRoot => 'Centralizar a raiz';

  @override
  String get mmCenterSelected => 'Centralizar o selecionado';

  @override
  String get mmZoomIn => 'Ampliar';

  @override
  String get mmZoomOut => 'Reduzir';

  @override
  String get mmLink => 'Ligar a outro nó';

  @override
  String get mmLinkHint => 'Toque no nó a ligar';

  @override
  String get mmCancel => 'Cancelar';

  @override
  String get mmDone => 'Concluído';

  @override
  String get mmSearch => 'Pesquisar';

  @override
  String get mmSearchHint => 'Pesquisar texto e notas';

  @override
  String get mmNoResults => 'Sem resultados';

  @override
  String get mmLayout => 'Disposição';

  @override
  String get mmTheme => 'Tema';

  @override
  String get mmExportTitle => 'Exportar';

  @override
  String get mmImportTitle => 'Importar';

  @override
  String get mmProperties => 'Propriedades';

  @override
  String get mmOutline => 'Estrutura';

  @override
  String get mmText => 'Texto';

  @override
  String get mmNotes => 'Notas';

  @override
  String get mmTags => 'Etiquetas';

  @override
  String get mmAddTag => 'Adicionar etiqueta';

  @override
  String get mmReferences => 'Ligações a itens';

  @override
  String get mmAddReference => 'Ligar um item';

  @override
  String get mmRelationships => 'Ligações entre nós';

  @override
  String get mmRelationshipLabel => 'Rótulo';

  @override
  String get mmRemoveRelationship => 'Remover ligação';

  @override
  String get mmReverseRelationship => 'Inverter direção';

  @override
  String get mmBackground => 'Preenchimento';

  @override
  String get mmTextColor => 'Cor do texto';

  @override
  String get mmShape => 'Forma';

  @override
  String get mmBorder => 'Borda';

  @override
  String get mmIcon => 'Ícone';

  @override
  String get mmBold => 'Negrito';

  @override
  String get mmItalic => 'Itálico';

  @override
  String get mmAlignment => 'Alinhamento';

  @override
  String get mmClear => 'Limpar';

  @override
  String get mmNoSelection => 'Selecione um nó para ver as propriedades';

  @override
  String get mmMore => 'Mais';

  @override
  String get mmHiddenNodes => 'ocultos';

  @override
  String get mmMissingReference => 'Indisponível';

  @override
  String get mmMinimap => 'Minimapa';

  @override
  String get mmLayoutLeftToRight => 'Da esquerda para a direita';

  @override
  String get mmLayoutRightToLeft => 'Da direita para a esquerda';

  @override
  String get mmLayoutTopToBottom => 'De cima para baixo';

  @override
  String get mmLayoutBalanced => 'Ambos os lados';

  @override
  String get mmLayoutRadial => 'Radial';

  @override
  String get mmShapeRounded => 'Arredondado';

  @override
  String get mmShapeRectangle => 'Retângulo';

  @override
  String get mmShapeEllipse => 'Elipse';

  @override
  String get mmShapePill => 'Pílula';

  @override
  String get mmShapeUnderline => 'Sublinhado';

  @override
  String get mmShapeNone => 'Sem forma';

  @override
  String get mmBorderSolid => 'Contínua';

  @override
  String get mmBorderDashed => 'Tracejada';

  @override
  String get mmBorderDotted => 'Pontilhada';

  @override
  String get mmBorderNone => 'Nenhuma';

  @override
  String get mmAlignStart => 'Início';

  @override
  String get mmAlignCenter => 'Centro';

  @override
  String get mmAlignEnd => 'Fim';

  @override
  String get mmExportPng => 'Exportar como imagem (PNG)';

  @override
  String get mmExportPdf => 'Exportar como PDF';

  @override
  String get mmExportSvg => 'Exportar como SVG';

  @override
  String get mmExportOpml => 'Exportar como estrutura (OPML)';

  @override
  String get mmExportMarkdown => 'Exportar como Markdown';

  @override
  String get mmExportFailed => 'Não foi possível exportar o mapa mental.';

  @override
  String get fcCanvasLabel => 'Tela do fluxograma';

  @override
  String get fcUndo => 'Desfazer';

  @override
  String get fcRedo => 'Refazer';

  @override
  String get fcDelete => 'Excluir';

  @override
  String get fcDuplicate => 'Duplicar';

  @override
  String get fcCopy => 'Copiar';

  @override
  String get fcCut => 'Recortar';

  @override
  String get fcPaste => 'Colar';

  @override
  String get fcSelectAll => 'Selecionar tudo';

  @override
  String get fcGroup => 'Agrupar';

  @override
  String get fcUngroup => 'Desagrupar';

  @override
  String get fcEditText => 'Editar texto';

  @override
  String get fcZoomIn => 'Ampliar';

  @override
  String get fcZoomOut => 'Reduzir';

  @override
  String get fcFitToScreen => 'Ajustar à tela';

  @override
  String get fcActualSize => 'Tamanho real';

  @override
  String get fcCenterOnSelection => 'Centralizar na seleção';

  @override
  String get fcSnapToGrid => 'Ajustar à grade';

  @override
  String get fcShowGrid => 'Mostrar grade';

  @override
  String get fcPanTool => 'Ferramenta de mover';

  @override
  String get fcSelectTool => 'Ferramenta de seleção';

  @override
  String get fcAddStep => 'Adicionar etapa aqui';

  @override
  String get fcPalette => 'Formas';

  @override
  String get fcProperties => 'Propriedades';

  @override
  String get fcText => 'Texto';

  @override
  String get fcNote => 'Nota';

  @override
  String get fcType => 'Tipo';

  @override
  String get fcShape => 'Forma';

  @override
  String get fcFillColor => 'Cor de preenchimento';

  @override
  String get fcLabel => 'Rótulo';

  @override
  String get fcCondition => 'Condição';

  @override
  String get fcRoute => 'Conector';

  @override
  String get fcDirection => 'Setas';

  @override
  String get fcLineStyle => 'Linha';

  @override
  String get fcTitle => 'Título';

  @override
  String get fcNothingSelected => 'Nada selecionado';

  @override
  String get fcManySelected => 'Vários itens selecionados';

  @override
  String get fcDefaultColor => 'Padrão';

  @override
  String get fcTextColor => 'Cor do texto';

  @override
  String get fcLineColor => 'Cor da linha';

  @override
  String get fcBold => 'Negrito';

  @override
  String get fcItalic => 'Itálico';

  @override
  String get fcFontSize => 'Tamanho do texto';

  @override
  String get fcTags => 'Etiquetas (separadas por vírgulas)';

  @override
  String get fcIcon => 'Ícone';

  @override
  String get fcLineWidth => 'Espessura da linha';

  @override
  String get fcResetRoute => 'Redefinir traçado';

  @override
  String get fcWaypoints => 'Pontos de dobra';

  @override
  String get fcLanes => 'Raias';

  @override
  String get fcAddLane => 'Adicionar raia';

  @override
  String get fcLaneSize => 'Largura da raia';

  @override
  String get fcMoveEarlier => 'Mover para cima';

  @override
  String get fcMoveLater => 'Mover para baixo';

  @override
  String get fcDeleteLane => 'Excluir raia';

  @override
  String get fcLaneOrientation => 'Direção das raias';

  @override
  String get fcLaneRows => 'Linhas';

  @override
  String get fcLaneColumns => 'Colunas';

  @override
  String get fcProfile => 'Verificações';

  @override
  String get fcProfileBasic => 'Básico';

  @override
  String get fcProfileProcess => 'Processo';

  @override
  String get fcProfileStrict => 'Rigoroso';

  @override
  String get fcOpenSubprocess => 'Abrir subprocesso';

  @override
  String get fcCreateSubprocess => 'Criar subprocesso';

  @override
  String get fcAutoLayout => 'Organizar automaticamente';

  @override
  String get fcLayoutTb => 'De cima para baixo';

  @override
  String get fcLayoutBt => 'De baixo para cima';

  @override
  String get fcLayoutLr => 'Da esquerda para a direita';

  @override
  String get fcLayoutRl => 'Da direita para a esquerda';

  @override
  String get fcApply => 'Aplicar';

  @override
  String get fcCancel => 'Cancelar';

  @override
  String get fcSearch => 'Pesquisar';

  @override
  String get fcAllTypes => 'Todos os tipos';

  @override
  String get fcNoMatches => 'Nenhum resultado';

  @override
  String get fcPrevious => 'Anterior';

  @override
  String get fcNext => 'Próximo';

  @override
  String get fcSelectUpstream => 'Selecionar caminho de entrada';

  @override
  String get fcSelectDownstream => 'Selecionar caminho de saída';

  @override
  String get fcSelectConnected => 'Selecionar conectados';

  @override
  String get fcEditLabel => 'Editar rótulo';

  @override
  String get fcDiagnostics => 'Verificação do diagrama';

  @override
  String get fcNoProblems => 'Nenhum problema encontrado.';

  @override
  String get fcMiniMap => 'Mapa geral';

  @override
  String get fcTypeStart => 'Início';

  @override
  String get fcTypeEnd => 'Fim';

  @override
  String get fcTypeProcess => 'Processo';

  @override
  String get fcTypeDecision => 'Decisão';

  @override
  String get fcTypeInput => 'Entrada';

  @override
  String get fcTypeOutput => 'Saída';

  @override
  String get fcTypeDocument => 'Documento';

  @override
  String get fcTypeDatabase => 'Banco de dados';

  @override
  String get fcTypeSubprocess => 'Subprocesso';

  @override
  String get fcTypeConnector => 'Conector';

  @override
  String get fcTypeManualOperation => 'Operação manual';

  @override
  String get fcTypeAnnotation => 'Anotação';

  @override
  String get fcExportPng => 'Exportar como imagem (PNG)';

  @override
  String get fcExportJson => 'Exportar como arquivo de fluxograma (JSON)';

  @override
  String get fcExportFailed => 'Não foi possível exportar o fluxograma.';

  @override
  String get skToolPen => 'Caneta';

  @override
  String get skToolEraser => 'Borracha de traços';

  @override
  String get skToolSelect => 'Selecionar e transformar';

  @override
  String get skToolPan => 'Mover vista';

  @override
  String get skToolShape => 'Forma';

  @override
  String get skToolText => 'Texto';

  @override
  String get skToolSticky => 'Nota adesiva';

  @override
  String get skToolFrame => 'Quadro';

  @override
  String get skToolConnector => 'Conector';

  @override
  String get skShapeRectangle => 'Retângulo';

  @override
  String get skShapeRoundedRectangle => 'Retângulo arredondado';

  @override
  String get skShapeEllipse => 'Elipse';

  @override
  String get skShapeTriangle => 'Triângulo';

  @override
  String get skShapePolygon => 'Polígono';

  @override
  String get skShapeLine => 'Linha';

  @override
  String get skShapeArrow => 'Seta';

  @override
  String get skShapeFreeform => 'Forma livre';

  @override
  String get skModeWhiteboard => 'Modo quadro branco (mudar para Esboço)';

  @override
  String get skModeSketch => 'Modo esboço (mudar para Quadro branco)';

  @override
  String skShapeTool(String kind) {
    return 'Forma: $kind';
  }

  @override
  String get skInsertImage => 'Inserir imagem';

  @override
  String get skFrames => 'Quadros';

  @override
  String get skFrameSelection => 'Enquadrar a seleção';

  @override
  String get skAddToFrame => 'Adicionar ao quadro selecionado';

  @override
  String get skRemoveFromFrame => 'Remover do quadro';

  @override
  String get skDeleteFrameWithContents => 'Excluir quadro com o conteúdo';

  @override
  String get skFillNone => 'Sem preenchimento';

  @override
  String get skFillLight => 'Preenchimento claro';

  @override
  String get skFillSolid => 'Preenchimento sólido';

  @override
  String skFillTooltip(String fill) {
    return 'Preenchimento da forma: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Lados do polígono: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides lados';
  }

  @override
  String get skRoutingStraight => 'Reto';

  @override
  String get skRoutingOrthogonal => 'Ortogonal';

  @override
  String skRoutingTooltip(String name) {
    return 'Traçado: $name';
  }

  @override
  String get skHeadNone => 'Nenhuma';

  @override
  String get skHeadArrow => 'Seta';

  @override
  String get skHeadTriangle => 'Triângulo';

  @override
  String skHeadStartTooltip(String head) {
    return 'Início: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Fim: $head';
  }

  @override
  String get skDashSolid => 'Contínua';

  @override
  String get skDashDashed => 'Tracejada';

  @override
  String get skDashDotted => 'Pontilhada';

  @override
  String skDashTooltip(String dash) {
    return 'Linha: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Remover pontos intermediários';

  @override
  String skFontSizeTooltip(String size) {
    return 'Tamanho da fonte: $size';
  }

  @override
  String get skBold => 'Negrito';

  @override
  String get skAlignStart => 'Início';

  @override
  String get skAlignCenter => 'Centro';

  @override
  String get skAlignEnd => 'Fim';

  @override
  String skAlignTooltip(String align) {
    return 'Alinhamento: $align';
  }

  @override
  String get skStickyColor => 'Cor da nota adesiva';

  @override
  String get skBrushPen => 'Caneta';

  @override
  String get skBrushPencil => 'Lápis';

  @override
  String get skBrushBasic => 'Básico';

  @override
  String get skBrushHighlighter => 'Marca-texto';

  @override
  String skBrushTooltip(String type) {
    return 'Pincel: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Cor #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Cor #$hex, selecionada';
  }

  @override
  String skBrushWidth(String width) {
    return 'Espessura $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Opacidade $percent %';
  }

  @override
  String get skUndo => 'Desfazer';

  @override
  String get skRedo => 'Refazer';

  @override
  String get skDeleteSelection => 'Excluir a seleção';

  @override
  String get skDuplicate => 'Duplicar';

  @override
  String get skArrange => 'Organizar';

  @override
  String get skZToFront => 'Trazer para a frente';

  @override
  String get skZForward => 'Avançar';

  @override
  String get skZBackward => 'Recuar';

  @override
  String get skZToBack => 'Enviar para trás';

  @override
  String get skAlignAndDistribute => 'Alinhar e distribuir';

  @override
  String get skAlignLeft => 'Alinhar à esquerda';

  @override
  String get skAlignCenterX => 'Centralizar horizontalmente';

  @override
  String get skAlignRight => 'Alinhar à direita';

  @override
  String get skAlignTop => 'Alinhar ao topo';

  @override
  String get skAlignMiddle => 'Centralizar verticalmente';

  @override
  String get skAlignBottom => 'Alinhar à base';

  @override
  String get skDistributeH => 'Distribuir horizontalmente';

  @override
  String get skDistributeV => 'Distribuir verticalmente';

  @override
  String get skFitToContent => 'Ajustar ao conteúdo';

  @override
  String get skZoom100 => 'Zoom a 100 %';

  @override
  String get skLayers => 'Camadas';

  @override
  String get skAddLayer => 'Adicionar camada';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Nenhum elemento',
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
  String get skUntitled => 'Esboço sem título';

  @override
  String skLayerName(int number) {
    return 'Camada $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Quadro $number';
  }

  @override
  String get skLossyTitle => 'Algumas imagens não podem ser exibidas';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imagens estão ausentes',
      one: '1 imagem está ausente',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imagens estão danificadas',
      one: '1 imagem está danificada',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first e $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Elas são salvas como estão (as referências e os dados danificados não mudam), então nada se perde, mas continuarão a mostrar marcadores.';
  }

  @override
  String get skLossyConfirm => 'Salvar mesmo assim';

  @override
  String get skActiveLayerMissing => 'A camada ativa não existe mais.';

  @override
  String skLayerLocked(String layer) {
    return 'A camada \"$layer\" está bloqueada. Desbloqueie-a ou escolha outra camada para desenhar.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'A camada \"$layer\" está oculta. Mostre-a ou escolha outra camada para desenhar.';
  }

  @override
  String get skSelectOneFrame =>
      'Selecione um quadro junto com os elementos a adicionar a ele.';

  @override
  String get skElementLocked => 'Este elemento está bloqueado.';

  @override
  String get skImageMissing =>
      'Falta uma imagem. O marcador é mantido; nada foi removido.';

  @override
  String get skImageDamaged =>
      'Uma imagem está danificada. O marcador é mantido; nada foi removido.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count extremidades de conector estão presas a objetos ausentes ou que não aceitam conectores; elas são desenhadas na última posição conhecida e mantidas.',
      one:
          '1 extremidade de conector está presa a um objeto ausente ou que não aceita conectores; ela é desenhada na última posição conhecida e mantida.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count valores de estilo de conector não são compatíveis com esta versão; o padrão é mostrado e o original é mantido ao salvar.',
      one:
          '1 valor de estilo de conector não é compatível com esta versão; o padrão é mostrado e o original é mantido ao salvar.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Este item não existe mais.';

  @override
  String get skRejAlreadyExists => 'Já existe um item com esta identidade.';

  @override
  String get skRejInsideGroup =>
      'Este elemento está dentro de um grupo. Desagrupe-o primeiro.';

  @override
  String get skRejNotTopLevel =>
      'Isso só funciona em elementos que não estão dentro de um grupo.';

  @override
  String get skRejConnectorsTopLevel =>
      'Conectores não podem ser colocados dentro de um grupo.';

  @override
  String get skRejCannotAttach =>
      'Conectores só podem ser presos a formas, texto, notas adesivas e imagens.';

  @override
  String get skRejInvalidAnchor =>
      'Este ponto não pode ser usado para prender um conector.';

  @override
  String get skRejNoGeometry =>
      'Este elemento não tem contorno com que trabalhar.';

  @override
  String get skRejNotALine => 'Isso só funciona em linhas retas e setas.';

  @override
  String get skRejEndpointsCoincide =>
      'As duas extremidades não podem estar no mesmo ponto.';

  @override
  String get skRejNotFinite => 'Esta posição está fora da tela.';

  @override
  String get skRejWouldFlip => 'A forma não pode ser menor que nada.';

  @override
  String get skRejRotatedNonUniform =>
      'Elementos girados só podem ser redimensionados proporcionalmente.';

  @override
  String get skRejFrameNotRotatable => 'Quadros não podem ser girados.';

  @override
  String get skRejNotAFrame => 'Escolha um quadro para isso.';

  @override
  String get skRejFrameInFrame =>
      'Um quadro não pode ser colocado dentro de outro quadro.';

  @override
  String get skRejAlreadyInFrame => 'Este elemento já está no quadro.';

  @override
  String get skRejNotInFrame => 'Este elemento não está em um quadro.';

  @override
  String get skRejFrameNeedsSize => 'Arraste para dar um tamanho ao quadro.';

  @override
  String get skRejNothingSelected => 'Selecione algo primeiro.';

  @override
  String get skRejNoExtent => 'A seleção não tem tamanho.';

  @override
  String get skRejGroupNeedsTwo =>
      'Selecione pelo menos dois elementos para agrupar.';

  @override
  String get skRejDifferentLayers =>
      'Os elementos selecionados estão em camadas diferentes.';

  @override
  String get skRejNotAGroup => 'Isto não é um grupo.';

  @override
  String get skRejNothingToDuplicate => 'Não há nada para duplicar.';

  @override
  String get skRejAlignNeedsTwo =>
      'Selecione pelo menos dois elementos para alinhar.';

  @override
  String get skRejDistributeNeedsThree =>
      'Selecione pelo menos três elementos para distribuir.';

  @override
  String get skRejLastLayer => 'A última camada não pode ser removida.';

  @override
  String get skRejInvalid => 'Não foi possível fazer esta alteração.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'A imagem tem $size MB; o limite é $limit MB.';
  }

  @override
  String get skImportType =>
      'Este arquivo não é uma imagem PNG, JPEG, WebP ou GIF.';

  @override
  String get skImportHeader =>
      'Não foi possível ler a imagem; o arquivo pode estar danificado.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'A imagem tem $width x $height pixels; o limite é $limit pixels por lado.';
  }

  @override
  String get skPlaceholderMissing => 'Imagem ausente';

  @override
  String get skPlaceholderDamaged => 'Imagem danificada';

  @override
  String get skPlaceholderUnreadable => 'Imagem ilegível';

  @override
  String skImageNotExported(String id) {
    return 'Não foi possível desenhar uma imagem ($id); um marcador foi desenhado no lugar.';
  }

  @override
  String get skCanvasLabel => 'Tela do esboço';

  @override
  String get skTextEditorLabel => 'Texto';

  @override
  String get skThisDeviceOnly => 'Somente neste dispositivo';

  @override
  String get skNeedsUpdate =>
      'Este esboço foi salvo por uma versão mais recente do LifeFlow. Atualize o LifeFlow para abri-lo; ele é mantido como está.';

  @override
  String get skFileMissing =>
      'O arquivo deste esboço não está neste dispositivo ou não pode ser lido.';

  @override
  String get skReasonAutosave => 'Salvo automaticamente';

  @override
  String get skNotSavedBanner => 'Não guardado: faltam algumas imagens.';

  @override
  String get skExportPng => 'Exportar como PNG';

  @override
  String get skExportSkch => 'Exportar como ficheiro Sketch';

  @override
  String get skExportSizeTitle => 'Escolha um tamanho';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Demasiado grande: mais de $side px por lado ou $limit MB de píxeis';
  }

  @override
  String get skExportEmpty => 'Nada para exportar: o esboço está vazio.';

  @override
  String get skExportFailed => 'Não foi possível exportar.';

  @override
  String get skExportBigTitle => 'Um ficheiro grande';

  @override
  String skExportBigBody(int mb) {
    return 'Este ficheiro terá cerca de $mb MB. É criado em memória e pode demorar. Continuar?';
  }

  @override
  String get skExportContinue => 'Exportar';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Demasiado grande para exportar: cerca de $mb MB; o máximo é $limit MB.';
  }

  @override
  String get dataPreparingExport => 'A preparar a exportação…';

  @override
  String get dataReadingFile => 'A ler o ficheiro…';

  @override
  String get dataRestoring => 'A restaurar…';

  @override
  String get dataExportBigTitle => 'Uma exportação grande';

  @override
  String dataExportBigBody(int mb) {
    return 'Esta exportação terá cerca de $mb MB. É escrita primeiro neste dispositivo e depois copiada para onde escolher. Continuar?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Esta exportação terá cerca de $mb MB, mais do que os $limit MB que um restauro aceita. Pode guardá-la, mas esta versão não a consegue restaurar. Continuar?';
  }

  @override
  String get syReviewSketch =>
      'Ambos os dispositivos alteraram este desenho. O mais recente é mostrado; o outro fica no Histórico do esboço como cópia em conflito.';

  @override
  String get syFilesNoRoomTitle => 'Sem espaço no servidor para desenhos';

  @override
  String get syFilesNoRoomBody =>
      'O armazenamento do servidor está cheio. Os esboços ficam neste dispositivo e aguardam; todo o resto é sincronizado. Esboços excluídos definitivamente saem do servidor 30 dias depois, ou um plano maior dá mais espaço.';

  @override
  String get syFilesUnreachableTitle => 'Desenhos aguardam envio';

  @override
  String get syFilesUnreachableBody =>
      'Não foi possível acessar o armazenamento de arquivos do servidor. Os esboços ficam neste dispositivo e vão na próxima sincronização; todo o resto foi sincronizado.';

  @override
  String get syFilesFailedTitle => 'O servidor não aceitou os desenhos';

  @override
  String get syFilesFailedBody =>
      'Talvez ainda não esteja configurado para arquivos. Os esboços ficam neste dispositivo e aguardam; todo o resto é sincronizado.';

  @override
  String syFilesRoom(String used) {
    return 'Desenhos no servidor: $used';
  }

  @override
  String get syFilesRoomHint =>
      'Um plano gratuito guarda 1 GB de arquivos no total.';

  @override
  String get syFilesRoomNearlyFull =>
      'Quase cheio: um plano gratuito guarda 1 GB de arquivos no total. Exclua os esboços de que não precisa mais para liberar espaço.';

  @override
  String get navGoals => 'Objetivos';

  @override
  String get navSettings => 'Configurações';

  @override
  String get navProfiles => 'Perfis';

  @override
  String get habitsAdd => 'Adicionar hábito';

  @override
  String get habitsNew => 'Novo hábito';

  @override
  String get habitsLoadError => 'Não foi possível carregar os hábitos.';

  @override
  String get habitsLoading => 'Carregando hábitos';

  @override
  String get habitsEmpty =>
      'Nenhum hábito ainda. Adicione um com +, ou abra o menu de uma tarefa e escolha \"Hábito e meta…\".';

  @override
  String get habitsNoRepeat => 'Sem repetição';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Adicionar uma medição para $title';
  }

  @override
  String get resultsTitle => 'Tarefas medidas que você mesmo marca';

  @override
  String get resultsHint =>
      'O que é mantido em cada período. Os períodos que terminam após uma alteração a seguem; o que já foi mantido permanece.';

  @override
  String get resultsTarget => 'Avaliar pela meta';

  @override
  String get resultsTargetHint => 'Alcançado, não alcançado ou sem dados.';

  @override
  String get resultsTick => 'Contar a marcação';

  @override
  String get resultsTickHint =>
      'Cumprido quando marcado; caso contrário, perdido.';

  @override
  String get resultsCouldNotLoad =>
      'Não foi possível carregar esta configuração.';

  @override
  String get calNewAllDayEvent => 'Novo evento de dia inteiro';

  @override
  String get apDragHandles => 'Alças de arrastar';

  @override
  String get apDragHandlesHint =>
      'Na Visão geral. Sem elas, pressione e segure uma linha para movê-la.';

  @override
  String get apAuto => 'Automático';

  @override
  String get apAlways => 'Sempre';

  @override
  String get apNever => 'Nunca';

  @override
  String get apFont => 'Fonte';

  @override
  String get apFontSystem => 'Sistema';

  @override
  String get apTextSize => 'Tamanho do texto';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => 'Somado ao tamanho de texto do dispositivo.';

  @override
  String get tpTitle => 'Tarefa';

  @override
  String get tpGone => 'Esta tarefa não existe mais.';

  @override
  String get tpFocus => 'Foco';

  @override
  String get tpTrash => 'Mover para a lixeira';

  @override
  String get tpRename => 'Renomear';

  @override
  String tpUnder(Object title) {
    return 'Subtarefa de $title';
  }

  @override
  String get tpList => 'Lista';

  @override
  String get tpColour => 'Cor';

  @override
  String get tpNotes => 'Notas';

  @override
  String get tpNotesHint => 'Adicionar notas';

  @override
  String get tpSaveNotes => 'Salvar notas';

  @override
  String get tpPlan => 'Planejamento';

  @override
  String get tpSchedule => 'Agendamento e lembretes';

  @override
  String get tpNotScheduled => 'Não agendada';

  @override
  String get tpNotTracked => 'Sem acompanhamento';

  @override
  String get tpSubtasks => 'Subtarefas';

  @override
  String get sySync => 'Sincronização';

  @override
  String get sySyncOff => 'Desativada · os dados ficam neste dispositivo';

  @override
  String get syUpToDate => 'Sincronizado';

  @override
  String syUpToDateAt(Object time) {
    return 'Sincronizado $time';
  }

  @override
  String get syNotSyncedYet => 'Ainda não sincronizado';

  @override
  String get sySyncing => 'Sincronizando…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterações para enviar',
      one: '1 alteração para enviar',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Sem acesso ao servidor · tentará de novo';

  @override
  String get sySignedOut => 'Sessão encerrada · entre para sincronizar';

  @override
  String get syUpdateNeeded =>
      'Atualize o LifeFlow para continuar sincronizando';

  @override
  String get syKeyChanged =>
      'Configurada novamente em outro dispositivo · desative e ative a sincronização';

  @override
  String get syWorkspaceGone => 'A cópia sincronizada foi excluída';

  @override
  String get syNotYours => 'Esta conta não pode sincronizar este perfil';

  @override
  String get syFailed => 'Falha na sincronização · tentará de novo';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterações para revisar',
      one: '1 alteração para revisar',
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
      'Mantém este perfil igual nos dispositivos conectados a esta conta. Criptografia de ponta a ponta: o servidor não consegue ler os dados.';

  @override
  String get syNotAvailable =>
      'A sincronização não está disponível nesta versão do LifeFlow.';

  @override
  String get sySignInFirst =>
      'Entre em uma conta para sincronizar este perfil.';

  @override
  String get syLockedProfile =>
      'Sessão encerrada. Entre novamente para sincronizar este perfil.';

  @override
  String get syOpenProfiles => 'Abrir Perfis';

  @override
  String get sySyncNow => 'Sincronizar agora';

  @override
  String get syWhenToSync => 'Quando sincronizar';

  @override
  String get syAutomatic => 'Automática';

  @override
  String get syAutomaticHint =>
      'Ao abrir o app, alguns segundos após uma alteração e a cada poucos minutos enquanto estiver aberto';

  @override
  String get syOnlySyncNow => 'Somente ao tocar em “Sincronizar agora”';

  @override
  String get syOnlySyncNowHint =>
      'Nada é enviado nem recebido até que se toque nele';

  @override
  String get syUndoJoin => 'Desfazer a adesão';

  @override
  String get syUndoJoinHint =>
      'Devolve este dispositivo ao estado anterior à adesão. O que já foi enviado permanece nos outros dispositivos.';

  @override
  String get syUndoJoinTitle => 'Desfazer a adesão?';

  @override
  String get syUndoJoinBody =>
      'Este dispositivo volta aos dados que tinha antes da adesão, e a sincronização é desativada. O que já foi enviado permanece nos outros dispositivos.';

  @override
  String get syUndo => 'Desfazer';

  @override
  String get syUndone => 'Este dispositivo voltou ao estado anterior à adesão.';

  @override
  String get syTurnOffTitle => 'Desativar a sincronização?';

  @override
  String get syTurnOffBody =>
      'Este dispositivo deixa de sincronizar este perfil. Os dados permanecem aqui, e os outros dispositivos mantêm suas cópias.';

  @override
  String get syTurnOff => 'Desativar';

  @override
  String get syTurnedOff =>
      'Sincronização desativada. Os dados ficam neste dispositivo.';

  @override
  String get syDeleteServer => 'Excluir meus dados do servidor';

  @override
  String get syDeleteServerHint =>
      'Remove a cópia sincronizada. Os dados deste dispositivo permanecem.';

  @override
  String get syDeleteServerTitle => 'Excluir seus dados do servidor?';

  @override
  String get syDeleteServerBody =>
      'A cópia criptografada no servidor é excluída e a sincronização é desativada. Este dispositivo mantém seus dados. Os outros dispositivos mantêm os deles, mas não podem mais sincronizar.';

  @override
  String get syDelete => 'Excluir';

  @override
  String get syDeleted => 'Seus dados foram excluídos do servidor.';

  @override
  String get syUpdateTitle => 'Atualizar o LifeFlow';

  @override
  String get syUpdateBody =>
      'Outro dispositivo usa uma versão mais nova do LifeFlow. Este dispositivo ainda envia suas alterações, mas não consegue receber as mais novas até ser atualizado.';

  @override
  String get syKeyChangedTitle => 'A sincronização foi configurada novamente';

  @override
  String get syKeyChangedBody =>
      'Outro dispositivo configurou a sincronização novamente com uma nova chave. Desative a sincronização aqui e ative-a com a nova chave de recuperação ou frase secreta.';

  @override
  String get syWorkspaceGoneTitle => 'A cópia sincronizada foi excluída';

  @override
  String get syWorkspaceGoneBody =>
      'A cópia sincronizada deste perfil foi excluída do servidor. Desative a sincronização aqui. Ao ativá-la de novo, uma nova cópia sincronizada é iniciada.';

  @override
  String get syReviewsTitle => 'Alterações para revisar';

  @override
  String get syNoReviews => 'Nada para revisar.';

  @override
  String get syReviewChanged =>
      'Alterado em dois dispositivos. A alteração mais recente foi mantida.';

  @override
  String get syReviewDeleted =>
      'Excluído em um dispositivo e editado em outro. Está na lixeira com as edições: restaure-o da lixeira para trazê-lo de volta.';

  @override
  String get syReviewUnreadable =>
      'Uma alteração que esta versão do LifeFlow não consegue ler.';

  @override
  String get syKeptValue => 'Mantida';

  @override
  String get syOtherValue => 'A outra alteração';

  @override
  String get syEmptyValue => '(vazio)';

  @override
  String get syKeepThis => 'Manter esta';

  @override
  String get syTakeOther => 'Usar a outra';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Tarefa',
        'event': 'Evento',
        'taskList': 'Lista',
        'calendar': 'Calendário',
        'schedule': 'Agendamento',
        'reminder': 'Lembrete',
        'exception': 'Alteração de uma ocorrência',
        'goal': 'Objetivo',
        'milestone': 'Marco',
        'goalLink': 'Vínculo de objetivo',
        'focusSession': 'Sessão de foco',
        'periodResult': 'Resultado de hábito',
        'workspaceSettings': 'Configurações',
        'document': 'Documento',
        'documentRevision': 'Versão do documento',
        'documentLink': 'Vínculo de documento',
        'aiSession': 'Sessão do Assistente',
        'aiMessage': 'Mensagem do Assistente',
        'aiProposal': 'Proposta do Assistente',
        'sketch': 'Esboço',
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
  String get syTurnOnTitle => 'Ativar a sincronização';

  @override
  String get syChecking => 'Verificando a conta…';

  @override
  String get syTryAgain => 'Tentar novamente';

  @override
  String get syProtectTitle => 'Como proteger os dados?';

  @override
  String get syProtectBody =>
      'Os dados são criptografados neste dispositivo antes de serem enviados. Para abri-los em outro dispositivo, é preciso uma destas opções. Se for perdida, a cópia sincronizada não poderá ser aberta, nem por nós.';

  @override
  String get syUseRecoveryKey => 'Chave de recuperação (recomendada)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 palavras, geradas automaticamente. Anote-as ou salve-as.';

  @override
  String get syUsePassphrase => 'Frase secreta';

  @override
  String get syUsePassphraseHint =>
      'Uma frase longa escolhida por você, com pelo menos 12 caracteres.';

  @override
  String get syYourRecoveryKey => 'Sua chave de recuperação';

  @override
  String get syRecoveryKeyBody =>
      'Anote estas 24 palavras em ordem, ou salve-as em um arquivo, e guarde-as em local seguro. Elas são necessárias para sincronizar outro dispositivo.';

  @override
  String get syRecoveryKeyQr => 'Código QR da chave de recuperação';

  @override
  String get sySaveToFile => 'Salvar em arquivo';

  @override
  String get sySaved => 'Salvo.';

  @override
  String get syRecoveryKeyFileHeader =>
      'Chave de recuperação do LifeFlow. Guarde-a em segurança: quem a tiver, junto com sua conta, pode ler seus dados sincronizados.';

  @override
  String get syNext => 'Avançar';

  @override
  String get syBack => 'Voltar';

  @override
  String get syConfirmKeyTitle => 'Confirmar a chave de recuperação';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Digite as palavras $first e $second da chave de recuperação.';
  }

  @override
  String syWordN(int n) {
    return 'Palavra $n';
  }

  @override
  String get syTurnOn => 'Ativar sincronização';

  @override
  String get syChoosePassphrase => 'Escolher uma frase secreta';

  @override
  String get syPassphrase => 'Frase secreta';

  @override
  String get syRepeatPassphrase => 'Repetir a frase secreta';

  @override
  String get syPassphraseHint =>
      'Pelo menos 12 caracteres. Algumas palavras sem relação entre si são fáceis de lembrar e difíceis de adivinhar.';

  @override
  String get syPassphrasesDiffer => 'As duas frases secretas não são iguais.';

  @override
  String get syJoinTitle => 'Entrar nos dados sincronizados';

  @override
  String get syJoinBody =>
      'Esta conta já sincroniza a partir de outro dispositivo. Desbloqueie os dados dela:';

  @override
  String get syRecoveryKey => 'Chave de recuperação';

  @override
  String get syRecoveryKeyHint => 'As 24 palavras, separadas por espaços';

  @override
  String get syJoinWhat => 'E os dados que já estão neste dispositivo?';

  @override
  String get syJoinMerge => 'Adicionar aos dados sincronizados (recomendado)';

  @override
  String get syJoinMergeHint =>
      'Os dois são mantidos: os dados deste dispositivo e os da conta.';

  @override
  String get syJoinReplace => 'Usar somente os dados sincronizados';

  @override
  String get syJoinReplaceHint =>
      'Os dados deste dispositivo são salvos em um arquivo e depois substituídos. É possível desfazer.';

  @override
  String get syJoin => 'Entrar';

  @override
  String get syTurnedOn => 'Sincronização ativada.';

  @override
  String get syJoined => 'Este dispositivo agora sincroniza com a conta.';

  @override
  String get syExportSaved =>
      'Os dados anteriores deste dispositivo foram salvos em um arquivo.';

  @override
  String get syExportNotSaved =>
      'Os dados anteriores deste dispositivo não foram salvos em um arquivo. Ainda é possível desfazer a adesão.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Sem acesso ao servidor. Verifique a conexão e tente novamente.',
        'signedOut': 'A sessão foi encerrada. Entre novamente em Perfis.',
        'notYours': 'Esta conta não pode sincronizar este perfil.',
        'recoveryKeyNotConfirmed':
            'Essas palavras não correspondem. Verifique as palavras nessas posições.',
        'recoveryKeyInvalid': 'Essa não é uma chave de recuperação válida.',
        'wrongRecoveryKey':
            'Essa chave de recuperação não abre os dados desta conta.',
        'wrongPassphrase': 'Essa frase secreta não abre os dados desta conta.',
        'passphraseTooShort': 'Use pelo menos 12 caracteres.',
        'passphraseTooCommon':
            'Essa frase secreta é muito comum. Escolha outra.',
        'alreadyOn': 'A sincronização já está ativada.',
        'notOn': 'A sincronização está desativada.',
        'nothingToUndo': 'Não há nada para desfazer.',
        'reviewGone': 'Isto já foi encerrado, ou o item não existe mais.',
        'other': 'Algo deu errado. Tente novamente.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Espaços';

  @override
  String get spPersonal => 'Pessoal';

  @override
  String get spNewSpace => 'Novo espaço…';

  @override
  String get spJoinSpace => 'Entrar com um código…';

  @override
  String spChooseSpace(String name) {
    return 'Espaços: $name';
  }

  @override
  String get spUnnamed => 'Um espaço compartilhado';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Proprietário',
        'editor': 'Editor',
        'viewer': 'Leitor',
        'other': 'Membro',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pessoas',
      one: '1 pessoa',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Somente leitura';

  @override
  String get spLeftCopy =>
      'Uma cópia somente leitura: você não está mais neste espaço';

  @override
  String get spLeftExport =>
      'Você não está mais neste espaço. Exporte uma cópia e depois remova-a.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Detalhes do espaço';
  }

  @override
  String get spSpaceName => 'Nome do espaço';

  @override
  String get spCreate => 'Criar';

  @override
  String get spCreated =>
      'O espaço está pronto. Convide alguém pelos detalhes dele.';

  @override
  String get spJoinTitle => 'Entrar em um espaço';

  @override
  String get spJoinHint => 'O código ou o link lifeflow://join/ recebido';

  @override
  String get spJoinNameHint => 'Como os outros do espaço vão reconhecer você';

  @override
  String get spJoinNameNeeded =>
      'Digite seu nome: os outros do espaço vão reconhecer você por ele.';

  @override
  String get spLook => 'Ver';

  @override
  String spInvitedAs(String role) {
    return 'Você foi convidado como $role.';
  }

  @override
  String get spJoinApproveNote =>
      'O proprietário permite a entrada após o pedido. Até lá, nada do espaço é exibido.';

  @override
  String get spJoinAtOnceNote => 'Você entra assim que participar.';

  @override
  String get spRulesTitle => 'Regras do espaço';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Se você sair ou for removido, o espaço desaparece dos seus dispositivos.',
        'disappearWithExport':
            'Se você sair ou for removido, poderá exportar uma cópia antes; depois o espaço desaparece dos seus dispositivos.',
        'keepReadOnly':
            'Se você sair ou for removido, mantém uma cópia somente leitura do que havia.',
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
        'ownerOnly': 'Somente o proprietário pode exportar o espaço.',
        'everyMember': 'Todos os membros podem exportar o espaço.',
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
        'approve': 'O proprietário aprova quem entra.',
        'joinAtOnce': 'As pessoas entram na hora com um código.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'O LifeFlow mantém estas regras, mas qualquer pessoa no espaço pode ler tudo enquanto estiver nele, e pode tirar capturas de tela ou copiar manualmente.';

  @override
  String get spJoin => 'Entrar';

  @override
  String get spAskedToJoin =>
      'Você pediu para entrar. O proprietário vai permitir a entrada.';

  @override
  String get spJoined => 'Você está no espaço.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Entre primeiro em uma conta (Perfis).',
        'syncOff':
            'Ative primeiro a sincronização (Configurações → Sincronização): ela leva as chaves dos seus espaços.',
        'offline':
            'Sem acesso ao servidor. Verifique a conexão e tente novamente.',
        'notAllowed': 'Sua função neste espaço não permite isso.',
        'noSuchInvitation':
            'Esse código não é válido: já foi usado, cancelado ou expirou.',
        'alreadyMember': 'Você já está neste espaço.',
        'spaceFull': 'Este espaço já tem 10 membros.',
        'tooManySpaces': 'Você já está em 10 espaços.',
        'ownerMustHandOver': 'Torne outra pessoa proprietária antes de sair.',
        'changedSinceShown': 'Algo mudou desde que você olhou. Veja novamente.',
        'cannotMove': 'Isto não pode ser movido.',
        'exportNotAllowed':
            'A regra de exportação do espaço não permite que você o exporte.',
        'other': 'Algo deu errado. Tente novamente.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Detalhes do espaço';

  @override
  String get spRename => 'Renomear o espaço';

  @override
  String get spYourName => 'Seu nome neste espaço';

  @override
  String get spYourNameHint => 'Exibido para os outros membros';

  @override
  String get spMembers => 'Membros';

  @override
  String get spWaiting => 'Pedem para entrar';

  @override
  String get spApprove => 'Permitir entrada';

  @override
  String get spTurnDown => 'Recusar';

  @override
  String get spRemove => 'Remover do espaço';

  @override
  String spRemoveConfirm(String name) {
    return 'Remover $name? A pessoa não poderá mais abrir o espaço; o que fica nos dispositivos dela segue a regra de saída do espaço.';
  }

  @override
  String spMakeRole(String role) {
    return 'Tornar $role';
  }

  @override
  String get spHandOver => 'Tornar proprietário';

  @override
  String spHandOverConfirm(String name) {
    return 'Tornar $name proprietário? Você passa a ser editor.';
  }

  @override
  String spYou(String name) {
    return '$name (você)';
  }

  @override
  String get spSomeone => 'Um membro';

  @override
  String spMemberActions(String name) {
    return 'Ações para $name';
  }

  @override
  String get spInvite => 'Convidar alguém';

  @override
  String get spInviteRole => 'Como';

  @override
  String get spInviteKind => 'Como a pessoa entra';

  @override
  String get spInviteApprove => 'Eu aprovo quem entra';

  @override
  String get spInviteAtOnce => 'Entrar na hora';

  @override
  String get spInviteAtOnceWarning =>
      'Qualquer pessoa que receber este código antes de ele ser usado pode entrar. Envie-o somente à pessoa convidada.';

  @override
  String get spInviteMake => 'Criar o convite';

  @override
  String get spInviteReady =>
      'Envie isto à pessoa, por qualquer aplicativo de mensagens';

  @override
  String get spInviteCode => 'Código';

  @override
  String get spInviteLink => 'Link';

  @override
  String get spCopy => 'Copiar';

  @override
  String get spCopied => 'Copiado.';

  @override
  String get spInviteQr => 'Código QR do convite';

  @override
  String get spInviteOnce => 'Para uma pessoa, válido por 7 dias.';

  @override
  String get spOpenInvitations => 'Convites abertos';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · até $date';
  }

  @override
  String get spCancelInvitation => 'Cancelar o convite';

  @override
  String get spRules => 'Regras';

  @override
  String get spRuleLeave => 'Quando alguém sai';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'O espaço desaparece',
        'disappearWithExport': 'Pode exportar antes',
        'keepReadOnly': 'Mantém uma cópia somente leitura',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Quem pode exportar';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Somente o proprietário',
        'everyMember': 'Todos os membros',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Convites por padrão';

  @override
  String spRulesChanged(String name) {
    return 'O proprietário alterou as regras de $name.';
  }

  @override
  String get spGotIt => 'Entendi';

  @override
  String get spExport => 'Exportar uma cópia';

  @override
  String get spExported => 'Salvo.';

  @override
  String get spLeave => 'Sair do espaço';

  @override
  String spLeaveConfirm(String name) {
    return 'Sair de $name?';
  }

  @override
  String get spDelete => 'Excluir o espaço para todos';

  @override
  String spDeleteConfirm(String name) {
    return 'Excluir $name para todos? Ninguém poderá mais abri-lo.';
  }

  @override
  String get spForget => 'Remover esta cópia';

  @override
  String get spMoveTo => 'Mover para um espaço…';

  @override
  String get spMoveOut => 'Mover para Pessoal…';

  @override
  String get spPickSpace => 'Mover para qual espaço?';

  @override
  String spMoveTitle(String name) {
    return 'Mover para $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Todos em $name verão:';
  }

  @override
  String get spMoveOutBody =>
      'Sai do espaço: para os outros, é como uma exclusão. Serão movidos:';

  @override
  String get spMoveNotes => 'As notas';

  @override
  String get spMoveDates => 'As datas e repetições';

  @override
  String spMoveMore(int n) {
    return 'e mais $n';
  }

  @override
  String get spMoveStays => 'Lembretes e acompanhamento permanecem com você.';

  @override
  String get spMove => 'Mover';

  @override
  String get spMoved => 'Movido.';

  @override
  String spCannotMove(String reason) {
    return 'Não pode ser movido: $reason';
  }

  @override
  String get spAssignedTo => 'Atribuída a';

  @override
  String get spNobody => 'Ninguém';

  @override
  String get spAssignedToMe => 'Atribuídas a mim';

  @override
  String spChangedBy(String name, String time) {
    return 'Alterado por $name, $time';
  }

  @override
  String get spSpaceDetails => 'Detalhes';

  @override
  String get spNoSpaces => 'Os espaços não estão disponíveis nesta versão.';

  @override
  String get spSyncNow => 'Sincronizar agora';

  @override
  String get navDocuments => 'Documentos';

  @override
  String get docNew => 'Novo documento';

  @override
  String get docNewSub => 'Novo subdocumento';

  @override
  String get docTitleLabel => 'Título';

  @override
  String get docUntitled => 'Sem título';

  @override
  String get docSearchHint => 'Pesquisar documentos e tarefas';

  @override
  String get docEmpty =>
      'Nenhum documento ainda. Adicione um com + e digite [[ nele para vincular outro.';

  @override
  String get docTrash => 'Lixeira';

  @override
  String get docTrashEmpty => 'A lixeira está vazia.';

  @override
  String get docLoading => 'Carregando documentos';

  @override
  String get docCouldNotLoad => 'Não foi possível carregar os documentos.';

  @override
  String docNoResults(String query) {
    return 'Nada encontrado para “$query”.';
  }

  @override
  String get docResultsDocuments => 'Documentos';

  @override
  String get docResultsTasks => 'Tarefas';

  @override
  String get docMoveUnder => 'Mover para dentro de…';

  @override
  String get docPickParent => 'Mover para dentro de';

  @override
  String get docTopLevel => 'No topo';

  @override
  String get docHistory => 'Histórico';

  @override
  String get docLinkItem => 'Vincular a uma tarefa ou objetivo…';

  @override
  String get docSaved => 'Salvo';

  @override
  String get docSaving => 'Salvando…';

  @override
  String get docUnsaved => 'Ainda não salvo';

  @override
  String get docViewOnly => 'Somente leitura';

  @override
  String get docTitleEdit => 'Editar o título';

  @override
  String get docTitleDone => 'Concluir o título';

  @override
  String get docStopReading => 'Parar a leitura em voz alta';

  @override
  String get docLinksMenu => 'Backlinks e itens vinculados';

  @override
  String get docInTrash =>
      'Este documento está na lixeira. Restaure-o para alterá-lo.';

  @override
  String get docUnreadable =>
      'Este documento não pode ser exibido: foi escrito por uma versão mais nova do LifeFlow ou está danificado. O histórico pode ter uma versão que abre.';

  @override
  String get docGone => 'Este documento não está mais aqui.';

  @override
  String get docBacklinks => 'Backlinks';

  @override
  String get docNoBacklinks => 'Nenhum documento com link para cá ainda.';

  @override
  String get docLinked => 'Vinculados';

  @override
  String get docNoLinked => 'Sem vínculo com tarefa, evento ou objetivo.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks backlinks',
      one: '1 backlink',
      zero: 'Nenhum backlink',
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
    return 'Versão $version';
  }

  @override
  String get docReasonSave => 'Salva';

  @override
  String get docReasonConflict =>
      'Mantida de uma alteração em dois dispositivos';

  @override
  String get docReasonRestore => 'Uma versão anterior foi restaurada';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'você';

  @override
  String docOnDevice(String who, String device) {
    return '$who, em $device';
  }

  @override
  String get docRestoreVersion => 'Restaurar esta versão';

  @override
  String get docRestored => 'Restaurada como uma nova versão.';

  @override
  String get docVersionUnreadable => 'Esta versão não pode ser exibida.';

  @override
  String get docLinkPickerTitle => 'Vincular a um documento';

  @override
  String get docLinkPickerHint => 'Encontrar um documento';

  @override
  String docCreateNamed(String title) {
    return 'Criar “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” está na lixeira. Restaure-o para abri-lo.';
  }

  @override
  String get docLinkMissing =>
      'Este link aponta para um documento que não está aqui.';

  @override
  String docLinkCopied(String url) {
    return 'Endereço copiado: $url';
  }

  @override
  String get docAttach => 'Anexar um arquivo';

  @override
  String docFileTooLarge(String size) {
    return 'Este arquivo é maior que $size.';
  }

  @override
  String get docFileNotKept => 'Não foi possível manter o arquivo.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'Em outro dispositivo · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Não pode ser lido · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Salvar uma cópia';

  @override
  String docFileSaved(String name) {
    return 'Cópia de $name salva.';
  }

  @override
  String docTrashed(String title) {
    return '“$title” e seus subdocumentos estão na lixeira.';
  }

  @override
  String get docItemDocuments => 'Documentos';

  @override
  String get docPickItemTitle => 'Vincular a uma tarefa ou objetivo';

  @override
  String get docPickItemHint => 'Encontrar uma tarefa';

  @override
  String get docGoalsHeader => 'Objetivos';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Tarefa',
        'event': 'Evento',
        'goal': 'Objetivo',
        'other': 'Item',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Não está mais aqui';

  @override
  String get docItemTrashed => 'Na lixeira';

  @override
  String get docItemDone => 'Concluído';

  @override
  String get docItemCancelled => 'Cancelado';

  @override
  String get docPlaceholder =>
      'Escreva aqui. Digite [[ para vincular um documento.';

  @override
  String get docToolParagraph => 'Texto';

  @override
  String get docToolHeading1 => 'Título 1';

  @override
  String get docToolHeading2 => 'Título 2';

  @override
  String get docToolHeading3 => 'Título 3';

  @override
  String get docToolBullet => 'Lista com marcadores';

  @override
  String get docToolNumbered => 'Lista numerada';

  @override
  String get docToolTodo => 'Lista de tarefas';

  @override
  String get docToolQuote => 'Citação';

  @override
  String get docToolCode => 'Bloco de código';

  @override
  String get docToolBold => 'Negrito';

  @override
  String get docToolItalic => 'Itálico';

  @override
  String get docToolUnderline => 'Sublinhado';

  @override
  String get docToolStrike => 'Tachado';

  @override
  String get docToolInlineCode => 'Código';

  @override
  String get docToolLink => 'Vincular a um documento';

  @override
  String get docToolIndent => 'Aumentar recuo';

  @override
  String get docToolOutdent => 'Diminuir recuo';

  @override
  String get docToolUndo => 'Desfazer';

  @override
  String get docToolRedo => 'Refazer';

  @override
  String get docChangedElsewhere =>
      'Este documento também foi alterado em outro dispositivo enquanto você escrevia. As duas versões estão no histórico.';

  @override
  String get docOpenAgain => 'Abrir novamente';

  @override
  String pdfOpen(String name) {
    return 'Abrir $name';
  }

  @override
  String get pdfFind => 'Buscar no PDF';

  @override
  String get pdfFindHint => 'Buscar';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index de $count';
  }

  @override
  String get pdfNoMatches => 'Nenhum resultado';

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
  String get pdfNextMatch => 'Próximo resultado';

  @override
  String get pdfCloseFind => 'Fechar busca';

  @override
  String get pdfZoomIn => 'Aumentar zoom';

  @override
  String get pdfZoomOut => 'Diminuir zoom';

  @override
  String get pdfPreviousPage => 'Página anterior';

  @override
  String get pdfNextPage => 'Próxima página';

  @override
  String pdfPageOf(int page, int count) {
    return 'Página $page de $count';
  }

  @override
  String get pdfCopy => 'Copiar o texto selecionado';

  @override
  String get pdfCopied => 'Texto selecionado copiado.';

  @override
  String get pdfCopyNotAllowed => 'Este PDF não permite copiar o texto.';

  @override
  String get pdfPasswordTitle => 'Senha';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” está protegido por senha.';
  }

  @override
  String get pdfPasswordWrong => 'Senha incorreta. Tente novamente.';

  @override
  String get pdfPasswordOpen => 'Abrir';

  @override
  String get pdfNeedsPassword => 'Este PDF só abre com a senha.';

  @override
  String get pdfCannotOpen =>
      'Não foi possível abrir este PDF. Ele pode estar danificado.';

  @override
  String get pdfTryAgain => 'Tentar novamente';

  @override
  String get docResultsFiles => 'Em arquivos PDF';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, página $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'Em “$title”';
  }

  @override
  String get docReadAloud => 'Ler em voz alta';

  @override
  String get ttsPlay => 'Ler';

  @override
  String get ttsPause => 'Pausar';

  @override
  String get ttsClose => 'Parar a leitura';

  @override
  String get ttsPrevious => 'Frase anterior';

  @override
  String get ttsNext => 'Próxima frase';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Frase $n de $count';
  }

  @override
  String get ttsSpeed => 'Velocidade';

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
        'en': 'inglês',
        'other': 'este idioma',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Este dispositivo não tem voz para $language. É possível escolher outra voz.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Para adicionar: Configurações do Windows → Hora e idioma → Fala → Adicionar vozes.';

  @override
  String get ttsAddVoiceAndroid =>
      'Para adicionar: Configurações do Android → Saída de texto para fala, e instale os dados de voz do mecanismo de fala (por exemplo, Serviços de fala do Google).';

  @override
  String get ttsNoVoices =>
      'Este dispositivo não tem vozes para leitura em voz alta.';

  @override
  String get ttsNothingToRead => 'Este documento não tem texto para ler.';

  @override
  String get ttsCouldNotRead => 'A voz parou: não foi possível ler esta frase.';

  @override
  String get ttsLoading => 'Buscando as vozes…';

  @override
  String get aiAssistant => 'Assistente';

  @override
  String get aiPlanMyDay => 'Planejar meu dia';

  @override
  String get aiFixConflicts => 'Resolver conflitos';

  @override
  String get aiPlanThisDay => 'Planejar este dia com o Assistente';

  @override
  String get aiAskAssistant => 'Perguntar ao Assistente';

  @override
  String aiDayLabel(String date) {
    return 'Dia: $date';
  }

  @override
  String get aiChangeDay => 'Alterar o dia';

  @override
  String get aiYourNote => 'Algo a acrescentar? (opcional)';

  @override
  String get aiWorking => 'O Assistente está trabalhando…';

  @override
  String get aiStop => 'Parar';

  @override
  String get aiApprove => 'Aprovar';

  @override
  String get aiApproveAll => 'Aprovar tudo';

  @override
  String get aiDismiss => 'Dispensar';

  @override
  String get aiRegenerate => 'Gerar novamente';

  @override
  String get aiStatusProposed => 'Proposta';

  @override
  String get aiStatusApplied => 'Aplicada';

  @override
  String get aiStatusStale => 'Desatualizada: algo mudou desde então';

  @override
  String get aiStatusFailed => 'Não foi possível aplicar';

  @override
  String get aiStatusDismissed => 'Dispensada';

  @override
  String get aiNothingChangesUntil => 'Nada muda até ser aprovado.';

  @override
  String get aiNothingToPlan =>
      'Não há tarefa aberta sem horário para planejar nesse dia.';

  @override
  String get aiNoConflicts => 'Nenhum conflito nesse dia.';

  @override
  String get aiNothingPlaced => 'O Assistente não encaixou nada.';

  @override
  String get aiDeclinedNoEngine =>
      'Configure um modelo primeiro: Configurações → Assistente.';

  @override
  String get aiDeclinedPrivacy =>
      'Nenhum modelo permitido pode receber estes dados, então nada foi enviado.';

  @override
  String get aiDeclinedSpace =>
      'O Assistente funciona somente no espaço Pessoal.';

  @override
  String get aiFailNotReady =>
      'O modelo não está pronto. Verifique Configurações → Assistente.';

  @override
  String get aiFailUnauthorized => 'O provedor recusou a chave.';

  @override
  String get aiFailRateLimited =>
      'O provedor pede para aguardar um momento. Tente novamente mais tarde.';

  @override
  String get aiFailNetwork => 'Sem conexão com o provedor.';

  @override
  String get aiFailCap =>
      'Isto ultrapassaria o limite mensal de tokens, então não foi enviado.';

  @override
  String get aiFailRefused => 'O modelo se recusou a responder.';

  @override
  String get aiFailMalformed =>
      'Não foi possível ler a resposta do modelo. Tente novamente.';

  @override
  String get aiFailStopped => 'Interrompido.';

  @override
  String aiFailOther(String reason) {
    return 'Algo deu errado: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Sem espaço nesse dia para: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'Neste dispositivo · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Nuvem · $model';
  }

  @override
  String get aiConsentTitle => 'Enviar ao modelo na nuvem?';

  @override
  String get aiConsentBody =>
      'Estes itens são privados. Eles só são enviados ao modelo na nuvem com sua autorização, apenas para esta solicitação.';

  @override
  String get aiConsentWaiting => 'Aguardando sua autorização';

  @override
  String get aiConsentLeftOut => 'Nunca enviados (não permitido)';

  @override
  String get aiConsentSend => 'Enviar';

  @override
  String get aiConsentWithout => 'Enviar sem estes';

  @override
  String get aiClassPublic => 'Público';

  @override
  String get aiClassPersonal => 'Pessoal';

  @override
  String get aiClassConfidential => 'Privado';

  @override
  String get aiClassRestricted => 'Saúde ou segredo';

  @override
  String get aiHistory => 'Histórico';

  @override
  String get aiNoHistory => 'Nenhuma conversa ainda.';

  @override
  String get navArchive => 'Arquivo';

  @override
  String get navTrash => 'Lixeira';

  @override
  String get shelfArchive => 'Arquivar';

  @override
  String get shelfInside => 'Ver o conteúdo';

  @override
  String get shelfUnarchive => 'Desarquivar';

  @override
  String shelfArchived(String title) {
    return '“$title” arquivado';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” voltou';
  }

  @override
  String get shelfArchiveEmpty =>
      'Nada arquivado. Arquive o que já terminou: fica guardado, não é excluído.';

  @override
  String get shelfTrashEmpty => 'A lixeira está vazia.';

  @override
  String get shelfAll => 'Tudo';

  @override
  String get shelfTasks => 'Tarefas';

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
      other: 'e mais $count',
      one: 'e mais 1',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'em $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Arquivado em $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Movido para a lixeira em $date';
  }

  @override
  String get shelfMoveToTrash => 'Mover para a lixeira';

  @override
  String get shelfRestore => 'Restaurar';

  @override
  String shelfRestored(String title) {
    return '“$title” restaurado';
  }

  @override
  String get shelfDeleteForever => 'Excluir permanentemente';

  @override
  String get shelfDeleteTitle => 'Excluir permanentemente?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” e o que veio com ele serão excluídos permanentemente, neste dispositivo e nos outros. Esta ação não pode ser desfeita.';
  }

  @override
  String get shelfDeletedForever => 'Excluído permanentemente';

  @override
  String get shelfEmptyTrash => 'Esvaziar a lixeira';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0 na lixeira serão excluídos permanentemente, neste dispositivo e nos outros. Esta ação não pode ser desfeita.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens excluídos permanentemente',
      one: '1 item excluído permanentemente',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Manter itens da lixeira por';

  @override
  String get shelfKeepHelp => 'Depois disso, são excluídos permanentemente.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Até eu esvaziar a lixeira';

  @override
  String get shelfShowScheduled =>
      'Mostrar itens arquivados no Calendário e na Linha do tempo';

  @override
  String get shelfShowScheduledHelp =>
      'Tarefas e eventos arquivados que estão agendados mantêm seu lugar ali. Desativado: ficam ocultos.';

  @override
  String get navAssistant => 'Assistente';

  @override
  String get aiChatHint =>
      'Pergunte sobre seus planos e documentos, ou peça uma alteração';

  @override
  String get aiChatSend => 'Enviar';

  @override
  String get aiNewChat => 'Nova conversa';

  @override
  String get aiChatIntro =>
      'Pergunte sobre suas tarefas, eventos e documentos de todos os espaços. O Assistente também pode propor alterações nas tarefas do espaço Pessoal. Nada muda até ser aprovado.';

  @override
  String get aiNotAvailable =>
      'O Assistente não está disponível nesta versão do app.';

  @override
  String get aiSettingsMenu => 'Configurações do Assistente';

  @override
  String get aiYou => 'Você';

  @override
  String get aiDeleteSession => 'Excluir a conversa';

  @override
  String get aiSessionDeleted => 'Conversa movida para a lixeira';

  @override
  String get aiAskTitle => 'Perguntar sobre este documento';

  @override
  String get aiAskHint => 'Sua pergunta';

  @override
  String get aiAsk => 'Perguntar';

  @override
  String get aiSettingsHint =>
      'Modelos neste dispositivo, um modelo na nuvem, as horas de um plano';

  @override
  String get aiLocalModels => 'Modelos neste dispositivo';

  @override
  String get aiRecommended => 'Recomendado';

  @override
  String get aiSlowHere => 'Lento neste dispositivo: não recomendado';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · cerca de $memory GB de memória';
  }

  @override
  String get aiDownload => 'Baixar';

  @override
  String aiDownloading(int percent) {
    return 'Baixando… $percent%';
  }

  @override
  String get aiUse => 'Usar';

  @override
  String get aiInUse => 'Em uso';

  @override
  String get aiDelete => 'Excluir';

  @override
  String get aiOwnFile => 'Seu próprio arquivo';

  @override
  String get aiUseModelFile => 'Usar um arquivo de modelo (GGUF)';

  @override
  String get aiModelFilePath => 'Caminho do arquivo GGUF';

  @override
  String get aiSlowWarningTitle => 'Modelos locais são lentos em celulares';

  @override
  String get aiSlowWarningBody =>
      'Em um celular, até o menor modelo leva cerca de 2 minutos para carregar e até vários minutos por resposta. Um modelo na nuvem com sua própria chave funciona melhor aqui. Baixar mesmo assim?';

  @override
  String get aiDownloadAnyway => 'Baixar mesmo assim';

  @override
  String aiDownloadBody(String size) {
    return 'Serão baixados $size. Use Wi-Fi, se possível.';
  }

  @override
  String get aiPreferred => 'Tentar primeiro';

  @override
  String get aiEngineDevice => 'O modelo deste dispositivo';

  @override
  String get aiEngineCloud => 'O modelo na nuvem';

  @override
  String get aiCloud => 'Modelo na nuvem';

  @override
  String get aiCloudOn => 'Usar um modelo na nuvem';

  @override
  String get aiCloudOnHint =>
      'Desativado por padrão. Itens privados só são enviados com sua autorização; dados de saúde, nunca.';

  @override
  String get aiProvider => 'Provedor';

  @override
  String get aiAddress => 'Endereço (https://…)';

  @override
  String get aiKey => 'Chave de API';

  @override
  String get aiKeySaved => 'Há uma chave salva para este provedor';

  @override
  String get aiNoKey => 'Nenhuma chave salva para este provedor';

  @override
  String get aiSaveKey => 'Salvar a chave';

  @override
  String get aiForgetKey => 'Esquecer a chave';

  @override
  String get aiModel => 'Modelo';

  @override
  String get aiLoadModels => 'Carregar os modelos';

  @override
  String get aiCap => 'Limite mensal de tokens (vazio: sem limite)';

  @override
  String aiUsed(int count) {
    return '$count tokens usados neste mês';
  }

  @override
  String get aiHours => 'Horas de um plano do dia';

  @override
  String get aiFrom => 'De';

  @override
  String get aiTo => 'Até';

  @override
  String get aiLanguage => 'Idioma dos planos';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Salvo';

  @override
  String aiModelsFailed(String reason) {
    return 'Não foi possível carregar os modelos: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Falha no download: $reason';
  }

  @override
  String get aiNotGguf => 'Este não é um arquivo de modelo GGUF.';

  @override
  String get extraOtherTimes => 'Outros horários';

  @override
  String get extraNone => 'Nenhum outro horário';

  @override
  String get extraAdd => 'Adicionar outro horário…';

  @override
  String extraAddTitle(String title) {
    return 'Outro horário para $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Alterar este horário de $title';
  }

  @override
  String get extraChange => 'Alterar este horário…';

  @override
  String get extraEditRepeat => 'Editar esta repetição…';

  @override
  String get extraRemove => 'Remover este horário';

  @override
  String get extraRemoveAll => 'Remover todos estes horários';

  @override
  String extraRemoveTooltip(String what) {
    return 'Remover $what';
  }

  @override
  String get extraAnother => 'Outro horário';

  @override
  String get extraMove => 'Mover este horário…';

  @override
  String get extraUndoChange => 'Desfazer a alteração deste horário';

  @override
  String aiTerms(String provider) {
    return 'Como $provider usa os dados (termos)';
  }

  @override
  String get aiTermsCopied => 'Link copiado: abra-o no navegador';

  @override
  String get calScheduleEvent => 'Agendar um evento aqui…';

  @override
  String get calPickEvent => 'Agendar qual evento?';

  @override
  String get calFilterTitle => 'Filtrar por título';

  @override
  String get calNoTasks => 'Ainda não há tarefas.';

  @override
  String get calNoEvents =>
      'Não há evento para agendar. Um evento cancelado precisa ser reativado antes.';

  @override
  String get calNoMatch => 'Nada corresponde.';

  @override
  String spSpaceNow(String name) {
    return 'Espaço: $name';
  }

  @override
  String get spCollapse => 'Recolher os espaços';

  @override
  String get docToolColor => 'Cor do texto';

  @override
  String get docToolHighlight => 'Destaque';

  @override
  String get docColorNone => 'Sem cor';

  @override
  String get docHighlightNone => 'Sem destaque';

  @override
  String get colRed => 'Vermelho';

  @override
  String get colOrange => 'Laranja';

  @override
  String get colGreen => 'Verde';

  @override
  String get colBlue => 'Azul';

  @override
  String get colPurple => 'Roxo';

  @override
  String get colGrey => 'Cinza';

  @override
  String get colYellow => 'Amarelo';

  @override
  String get colPink => 'Rosa';

  @override
  String get docKeepReading => 'Continuar lendo';

  @override
  String get docAdd => 'Adicionar';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma do sistema';

  @override
  String get languageSystemHint =>
      'Usa o idioma deste dispositivo quando o LifeFlow o tiver, e inglês quando não tiver.';

  @override
  String get languageChoose => 'Escolher um idioma';

  @override
  String get languageNote =>
      'Algumas partes do app ainda não foram traduzidas e continuam em inglês.';

  @override
  String get docViewAs => 'Exibir como';

  @override
  String get docViewList => 'Lista';

  @override
  String get docViewGrid => 'Grade';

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
  String get docGridUp => 'Subir um nível';

  @override
  String get docGridFolderEmpty => 'Não há subdocumentos aqui.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Adicionar um PDF';

  @override
  String get docAddPdfHint => 'Um documento com o arquivo dentro';

  @override
  String docNotPdf(String name) {
    return '$name não é um arquivo PDF.';
  }

  @override
  String get docPdfNotAttached =>
      'O documento foi criado, mas não foi possível colocar o PDF nele.';

  @override
  String get docOpenLinked => 'Abrir';

  @override
  String get docPreviewEmpty => 'Este documento está vazio.';

  @override
  String get docPreviewMore => 'O documento continua.';

  @override
  String get docPreviewOpenHint =>
      'Abra-o para ler tudo, ou continue lendo aqui.';

  @override
  String get spExpand => 'Mostrar os espaços';

  @override
  String get calDoneReopens => 'Concluído · ao agendar, é reaberto';

  @override
  String get calCancelledEvent => 'Cancelado · reative-o primeiro';
}
