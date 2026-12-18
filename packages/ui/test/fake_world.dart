import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/ui.dart';
import 'package:ui/src/screens/calendar_grid_view.dart' show calendarOpeningHourHeightProvider;

import 'fake_documents.dart';
import 'fake_pdf.dart';
import 'fake_sketches.dart';
import 'fake_tts.dart';

/// In-memory stand-in for the application ports. Like the real implementation
/// the task stream is bound to the profile that is active when it subscribes
/// (LF-INV-ID-002), so a UI that forgets to re-subscribe after a switch fails.
class FakeWorld
    implements
        TaskQueries,
        TaskService,
        ProfileService,
        AccountService,
        DataTransferService,
        FileGateway,
        SettingsService,
        TaskScheduling,
        AgendaQueries,
        ZoneCatalog {
  FakeWorld({
    required Map<String, List<TaskView>> tasks,
    required this.profiles,
    required this.activeId,
  }) : _tasks = tasks;

  final Map<String, List<TaskView>> _tasks;
  final List<ProfileView> profiles;
  String activeId;

  /// Every service call, in order, e.g. `create:Title:parentId`.
  final calls = <String>[];

  /// When set, the next write returns this failure instead of applying.
  CommandFailure? failNext;

  final _changes = StreamController<void>.broadcast();
  var _n = 0;

  List<TaskView> _mine() => _tasks[activeId]!;

  /// The task list of profile [id] (test setup).
  List<TaskView> tasks(String id) => _tasks[id]!;

  @override
  Stream<List<TaskView>> watchTasks() async* {
    final id = activeId; // bound at subscribe time
    // Order keys follow the Overview fake's order (P03 UX U3).
    yield [for (final t in _tasks[id]!) overview.keyed(t)];
    await for (final _ in _changes.stream) {
      yield [for (final t in _tasks[id]!) overview.keyed(t)];
    }
  }

  CommandResult? _failure() {
    final f = failNext;
    failNext = null;
    return f;
  }

  @override
  Future<CommandResult> create(String title, {String? parentId, String? listId}) async {
    calls.add('create:$title:$parentId' + (listId == null ? '' : ':$listId'));
    final f = _failure();
    if (f != null) return f;
    final id = 'new${_n++}';
    _mine().add(TaskView(
        id: id,
        title: title,
        status: 'inbox',
        parentId: parentId,
        listId: parentId == null ? listId : null,
        createdAt: DateTime(2026)));
    _changes.add(null);
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> setNotes(String id, String? notes) async {
    calls.add('notes:$id:${notes ?? '-'}');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, setNotes: true, notes: notes));
    return CommandOk(id, Version.initial, const []);
  }

  // UX5 (ADR-0116)
  @override
  Future<CommandResult> setPlace(String id, PlaceInput? place) async {
    final p = place?.normalized();
    calls.add('place:$id:${p == null ? '-' : jsonEncode(p.toJson())}');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, setWhere: true, where: p));
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> setLinks(String id, List<LinkInput> links) async {
    calls.add('links:$id:${links.map((l) => l.title == null ? l.url : '${l.title}=${l.url}').join('|')}');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, links: links));
    return CommandOk(id, Version.initial, const []);
  }

  // UX9 (ADR-0120): lock:<id>:<true|false>
  @override
  Future<CommandResult> setLockSubtasks(String id, {required bool locked}) async {
    calls.add('lock:$id:$locked');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, lockSubtasks: locked));
    return CommandOk(id, Version.initial, const []);
  }

  // UX7 (ADR-0118): files:<id>:<name|name...>
  @override
  Future<CommandResult> setFiles(String id, List<AttachmentRef> files) async {
    calls.add('files:$id:${files.map((f) => f.name).join('|')}');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, files: files));
    return CommandOk(id, Version.initial, const []);
  }

  // UX6 (ADR-0117): checklist:<id>:<line|[x]line|...>
  @override
  Future<CommandResult> setChecklist(String id, List<ChecklistItem> items) async {
    calls.add('checklist:$id:${describeChecklist(items)}');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, checklist: items));
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> rename(String id, String title) async {
    calls.add('rename:$id:$title');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, title: title));
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> complete(String id,
      {required bool withDescendants}) async {
    calls.add('complete:$id:$withDescendants');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, status: 'done'));
    if (withDescendants) {
      for (final c in _mine().where((t) => t.parentId == id).toList()) {
        _replace(c.id, (t) => _copy(t, status: 'done'));
      }
    }
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> reopen(String id) async {
    calls.add('reopen:$id');
    final f = _failure();
    if (f != null) return f;
    _replace(id, (t) => _copy(t, status: 'todo'));
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> trash(String id, {bool withSubtasks = false}) async {
    calls.add(withSubtasks ? 'trash:$id:all' : 'trash:$id');
    final f = _failure();
    if (f != null) return f;
    final list = _mine();
    final gone = list.firstWhere((t) => t.id == id);
    if (withSubtasks) {
      final ids = {id};
      var grew = true;
      while (grew) {
        grew = false;
        for (final t in list) {
          if (t.parentId != null && ids.contains(t.parentId) && ids.add(t.id)) grew = true;
        }
      }
      list.removeWhere((t) => ids.contains(t.id));
    } else {
      list.removeWhere((t) => t.id == id);
      for (var i = 0; i < list.length; i++) {
        final t = list[i];
        if (t.parentId == id) {
          list[i] = TaskView(
              id: t.id, title: t.title, status: t.status,
              parentId: gone.parentId, createdAt: t.createdAt);
        }
      }
    }
    _changes.add(null);
    return CommandOk(id, Version.initial, const []);
  }

  // --- SettingsService --------------------------------------------------------
  SubtaskTrashPolicy trashPolicy = SubtaskTrashPolicy.ask;

  @override
  Future<SubtaskTrashPolicy> subtaskTrashPolicy() async => trashPolicy;

  @override
  Future<void> setSubtaskTrashPolicy(SubtaskTrashPolicy policy) async {
    calls.add('setTrashPolicy:${policy.name}');
    trashPolicy = policy;
  }

  ThemePreference theme = ThemePreference.system;

  @override
  Future<ThemePreference> themePreference() async => theme;

  /// P06b W6 (ADR-0094): the trash's retention and whether archived items
  /// that are scheduled show on the Calendar.
  int retentionDays = defaultTrashRetentionDays;
  bool showArchived = false;

  @override
  Future<int> trashRetentionDays() async => retentionDays;

  @override
  Future<void> setTrashRetentionDays(int days) async {
    calls.add('retention:$days');
    retentionDays = days;
  }

  DocumentsLayout documentsLayoutValue = DocumentsLayout.list;
  @override
  Future<DocumentsLayout> documentsLayout() async => documentsLayoutValue;
  @override
  Future<void> setDocumentsLayout(DocumentsLayout layout) async {
    calls.add('settings.documentsLayout:${layout.name}');
    documentsLayoutValue = layout;
  }

  // UX18 (ADR-0134).
  TimelineLayout timelineLayoutValue = TimelineLayout.list;
  bool timelineSkipsEmpty = false;
  @override
  Future<TimelineLayout> timelineLayout() async => timelineLayoutValue;
  @override
  Future<void> setTimelineLayout(TimelineLayout layout) async {
    calls.add('settings.timelineLayout:${layout.name}');
    timelineLayoutValue = layout;
  }

  @override
  Future<bool> timelineSkipsEmptyDays() async => timelineSkipsEmpty;
  @override
  Future<void> setTimelineSkipsEmptyDays(bool skip) async {
    calls.add('settings.timelineSkipEmpty:$skip');
    timelineSkipsEmpty = skip;
  }

  /// UX22: the hour height the day and week views open with (null: fit).
  double? calendarOpeningHourHeight = 48;

  // UX20 (ADR-0136).
  LinkPreviewStyle linkPreview = LinkPreviewStyle.sheet;
  @override
  Future<LinkPreviewStyle> linkPreviewStyle() async => linkPreview;
  @override
  Future<void> setLinkPreviewStyle(LinkPreviewStyle style) async {
    calls.add('settings.linkPreview:${style.name}');
    linkPreview = style;
  }

  // UX26 (ADR-0142).
  NavLayout navLayoutValue = const NavLayout();
  @override
  Future<NavLayout> navLayout() async => navLayoutValue;
  @override
  Future<void> setNavLayout(NavLayout layout) async {
    calls.add('settings.nav:${layout.order.join(',')}|${(layout.hidden.toList()..sort()).join(',')}');
    navLayoutValue = layout;
  }
  String? appLanguageValue;
  @override
  Future<String?> appLanguage() async => appLanguageValue;
  @override
  Future<void> setAppLanguage(String? code) async {
    calls.add('settings.language:${code ?? 'system'}');
    appLanguageValue = code;
  }

  @override
  Future<bool> showArchivedScheduled() async => showArchived;

  @override
  Future<void> setShowArchivedScheduled(bool show) async {
    calls.add('showArchived:$show');
    showArchived = show;
  }

  /// P04 T5 (D8): this device's "When to sync".
  SyncWhen syncWhenSetting = SyncWhen.automatic;

  @override
  Future<SyncWhen> syncWhen() async => syncWhenSetting;

  @override
  Future<void> setSyncWhen(SyncWhen when) async {
    calls.add('syncWhen:${when.name}');
    syncWhenSetting = when;
  }

  /// P05b D9: the last page of each PDF on this device, by hash.
  final pdfPages = <String, int>{};

  @override
  Future<int?> lastPdfPage(String hash) async => pdfPages[hash];

  @override
  Future<void> setLastPdfPage(String hash, int page) async {
    calls.add('pdfPage:$page');
    if (page >= 1) pdfPages[hash] = page;
  }

  /// UX21: the toggles closed on this device, by document.
  final closedToggleIds = <String, Set<String>>{};
  @override
  Future<Set<String>> closedToggles(String documentId) async => {...?closedToggleIds[documentId]};
  @override
  Future<void> setClosedToggles(String documentId, Set<String> blockIds) async {
    calls.add('settings.closedToggles:$documentId:${(blockIds.toList()..sort()).join(',')}');
    closedToggleIds[documentId] = {...blockIds};
  }

  /// P05b D7: reading aloud on this device.
  double speed = 1.0;
  final voiceFor = <String, String>{};

  @override
  Future<double> readingSpeed() async => speed;

  @override
  Future<void> setReadingSpeed(double s) async {
    calls.add('speed:$s');
    speed = s;
  }

  @override
  Future<String?> readingVoice(String language) async => voiceFor[language];

  @override
  Future<void> setReadingVoice(String language, String name) async {
    calls.add('voice:$language:$name');
    voiceFor[language] = name;
  }

  @override
  Future<void> setThemePreference(ThemePreference preference) async {
    calls.add('setTheme:${preference.name}');
    theme = preference;
  }

  // WS1 (ADR-0123): the workspace is off unless a test turns it on (most
  // tests run at a width of 1000, which is wide).
  AppearanceSettings look = const AppearanceSettings(workspace: false);

  @override
  Future<AppearanceSettings> appearance() async => look;

  @override
  Future<void> setAppearance(AppearanceSettings settings) async {
    calls.add('setAppearance:${settings.dragHandles.name}:${settings.font.name}:${settings.textScale}');
    look = settings.copyWith();
  }

  Set<String> collapsed = {};

  @override
  Future<Set<String>> collapsedItems() async => {...collapsed};

  @override
  Future<void> setCollapsedItems(Set<String> ids) async {
    calls.add('setCollapsed:${(ids.toList()..sort()).join(',')}');
    collapsed = {...ids};
  }

  /// WS3: the workspace layouts kept, by profile (not in [calls]: they are
  /// written after a pause, at any time).
  Map<String, String> layouts = {};

  /// Set: a layout is read only once it completes (a slow store).
  Completer<void>? layoutGate;

  @override
  Future<String?> workspaceLayout(String profileId) async {
    final read = layouts[profileId];
    await layoutGate?.future;
    return read;
  }

  @override
  Future<void> setWorkspaceLayout(String profileId, String? layout) async {
    if (layout == null) {
      layouts.remove(profileId);
    } else {
      layouts[profileId] = layout;
    }
  }

  PlanningSettings planning = const PlanningSettings();

  @override
  Future<PlanningSettings> planningSettings() async => planning;

  @override
  Future<void> setPlanningSettings(PlanningSettings settings) async {
    final s = settings.clamped();
    calls.add('setPlanning:${s.maxOccurrences}:${s.maxWindowDays}:'
        '${s.defaultMonthEnd.name}:${s.firstDayOfWeek.name}');
    planning = s;
  }

  // --- TaskScheduling + AgendaQueries + ZoneCatalog ---------------------------

  /// What Today and Upcoming show (test setup; done flags follow the calls).
  Agenda today = const Agenda([]);
  Agenda upcoming = const Agenda([]);

  @override
  Future<CommandResult> setSchedule(String taskId, TaskScheduleInput? schedule) async {
    calls.add('setSchedule:$taskId:${describeInput(schedule)}');
    final f = _failure();
    if (f != null) return f;
    _replace(taskId, (t) => _copy(t, schedule: schedule, setSchedule: true));
    return CommandOk(taskId, Version.initial, const []);
  }

  @override
  Future<CommandResult> changeOccurrence(
      String taskId, LocalDate originalDate, OccurrenceChange? change) async {
    final what = switch (change) {
      null => 'undo',
      SkipThisOccurrence() => 'skip',
      MoveThisOccurrence(:final toDate, :final toTime, :final minutes) =>
          'move>$toDate${toTime == null ? '' : '@$toTime'}${minutes == null ? '' : '+${minutes}min'}',
    };
    calls.add('change:$taskId@$originalDate:$what');
    final f = _failure();
    if (f != null) return f;
    _changes.add(null);
    return CommandOk(taskId, Version.initial, const []);
  }

  @override
  Future<CommandResult> setOccurrenceDone(String taskId, LocalDate originalDate,
      {required bool done}) async {
    calls.add('occurrenceDone:$taskId@$originalDate:$done');
    final f = _failure();
    if (f != null) return f;
    Agenda mark(Agenda a) => Agenda([
          for (final i in a.items)
            i.taskId == taskId && i.originalDate == originalDate
                ? AgendaItem(
                    taskId: i.taskId,
                    title: i.title,
                    originalDate: i.originalDate,
                    start: i.start,
                    end: i.end,
                    deadline: i.deadline,
                    isRepeating: i.isRepeating,
                    isDone: done,
                    isMoved: i.isMoved,
                    isOverdue: i.isOverdue)
                : i,
        ], truncated: a.truncated);
    today = mark(today);
    upcoming = mark(upcoming);
    _changes.add(null);
    return CommandOk(taskId, Version.initial, const []);
  }

  @override
  Future<TaskScheduleInput?> scheduleOf(String taskId) async =>
      _mine().where((t) => t.id == taskId).firstOrNull?.schedule;

  Stream<Agenda> _agenda(Agenda Function() read) async* {
    yield read();
    await for (final _ in _changes.stream) {
      yield read();
    }
  }

  @override
  Stream<Agenda> watchToday() => _agenda(() => today);

  @override
  Stream<Agenda> watchUpcoming({int days = 14}) => _agenda(() => upcoming);

  @override
  Stream<Agenda> watchRange(LocalDate from, LocalDate to) => _agenda(() => const Agenda([]));

  static const zones = ['Asia/Ho_Chi_Minh', 'Europe/Berlin', 'UTC'];

  @override
  List<String> zoneNames() => zones;

  @override
  bool isKnown(String zone) => zones.contains(zone);

  /// UX12: the zones' offsets in November (no summer time in the tests).
  static const _offsets = {'Asia/Ho_Chi_Minh': 7, 'Europe/Berlin': 1, 'UTC': 0};

  @override
  SchedulePointInput inZone(SchedulePointInput p, String zone) {
    if (!p.isTimed || p.zone == zone || !isKnown(zone) || !isKnown(p.zone!)) return p;
    final d = p.date, t = p.time!;
    final at = DateTime.utc(d.year, d.month, d.day, t.hour, t.minute)
        .add(Duration(hours: _offsets[zone]! - _offsets[p.zone!]!));
    return SchedulePointInput.at(LocalDate(at.year, at.month, at.day), TimeOfDayValue(at.hour, at.minute), zone);
  }

  @override
  Future<ProfileView?> active() async =>
      profiles.firstWhere((p) => p.id == activeId).asActive(true);

  @override
  Future<List<ProfileView>> list() async =>
      [for (final p in profiles) p.asActive(p.id == activeId)];

  @override
  Future<CommandResult> delete(String profileId) async {
    calls.add('deleteProfile:$profileId');
    final f = _failure();
    if (f != null) return f;
    profiles.removeWhere((p) => p.id == profileId);
    _tasks.remove(profileId);
    return CommandOk(profileId, Version.initial, const []);
  }

  @override
  Future<CommandResult> switchTo(String profileId) async {
    calls.add('switch:$profileId');
    final f = _failure();
    if (f != null) return f;
    activeId = profileId;
    return CommandOk(profileId, Version.initial, const []);
  }

  // --- DataTransferService + FileGateway --------------------------------------

  /// What the save dialog answers (false = the user cancelled).
  bool saveResult = true;

  /// What the open dialog returns (null = cancelled).
  String? pickResult;
  bool pickTooLarge = false;
  bool pickThrows = false;

  /// P05a T9: when set, the export is a .zip with these bytes (S5-3f: kept
  /// by the fake under a path of its own, as the app writes it on disk).
  Uint8List? exportArchive;

  /// S5-3f: what the size estimate says (default: small).
  int exportEstimate = 1000;

  /// When set, the estimate waits for it (a slow export, for the note).
  Completer<int>? estimateGate;

  /// The files the fake holds by path: the exports it wrote, the file picked.
  final fakeFiles = <String, Uint8List>{};

  /// What inspect returns; default: a profile not on this device.
  RestorePreview? nextPreview;

  /// What the next restores return, in order; when empty, a restore adds a
  /// new profile.
  final restoreResults = <RestoreOutcome>[];
  bool canUndo = false;

  @override
  Future<ExportFile> exportActiveProfile() async {
    calls.add('export');
    // P05a T9: an export with files is a .zip.
    if (exportArchive case final zip?) {
      return ExportFile(
          suggestedName: 'lifeflow-test-2026-11-07.lifeflow.zip',
          contents: '{"fake":"export"}',
          taskCount: _mine().length,
          archivePath: (fakeFiles['fake://exports/1.zip'] = zip).isEmpty ? null : 'fake://exports/1.zip',
          archiveBytes: zip.length,
          fileCount: 1);
    }
    return ExportFile(
        suggestedName: 'lifeflow-test-2026-11-07.lifeflow.json',
        contents: '{"fake":"export"}',
        taskCount: _mine().length);
  }

  // P05a T9: a picked file; the fake's files are JSON text.
  @override
  Future<RestorePreview> inspectFile(Uint8List file) => inspect(utf8.decode(file));

  @override
  Future<RestorePreview> inspectPath(String path) => inspect(utf8.decode(fakeFiles[path]!));

  @override
  Future<RestoreOutcome> restorePath(String path, {RestoreChoice? choice}) => restore(utf8.decode(fakeFiles[path]!), choice: choice);

  @override
  Future<int> estimateExport() async {
    calls.add('estimate');
    if (estimateGate case final g?) return g.future;
    return exportEstimate;
  }

  @override
  Future<void> discardExport(ExportFile file) async {
    final p = file.archivePath;
    if (p == null) return;
    calls.add('discard:$p');
    fakeFiles.remove(p);
  }

  @override
  Future<RestoreOutcome> restoreFile(Uint8List file, {RestoreChoice? choice}) =>
      restore(utf8.decode(file), choice: choice);

  @override
  Future<RestorePreview> inspect(String text) async {
    calls.add('inspect:$text');
    return nextPreview ??
        const RestoreAsNewProfile(displayName: 'Backup of work', taskCount: 3);
  }

  @override
  Future<RestoreOutcome> restore(String text, {RestoreChoice? choice}) async {
    calls.add('restore:$text:${_choice(choice)}');
    if (restoreResults.isNotEmpty) {
      final r = restoreResults.removeAt(0);
      if (r is RestoredInto && !r.changedNothing) canUndo = true;
      return r;
    }
    final id = 'restored${_n++}';
    profiles.add(ProfileView(
        id: id, displayName: 'Backup of work', isActive: false, isBound: false));
    _tasks[id] = [];
    return Restored(profiles.last, taskCount: 3);
  }

  static String _choice(RestoreChoice? c) => c == null
      ? '-'
      : c.mode == RestoreMode.overwrite
          ? 'overwrite'
          : 'merge(newer=${c.takeNewer},missing=${c.addMissing},keepParents=${c.keepDeviceParents})';

  @override
  Future<bool> canUndoRestore() async => canUndo;

  @override
  Future<RestoreOutcome> undoLastRestore() async {
    calls.add('undo');
    canUndo = false;
    return const RestoredInto(added: 0, updated: 1, removed: 0, undoAvailable: false);
  }

  @override
  Future<bool> saveText(String suggestedName, String text) async {
    calls.add('save:$suggestedName');
    return saveResult;
  }

  @override
  Future<String?> pickExportPath({required int maxBytes}) async {
    calls.add('pick');
    if (pickTooLarge) throw const FileTooLarge();
    if (pickThrows) throw StateError('disk error');
    if (pickResult == null) return null;
    const path = 'fake://picked/export';
    fakeFiles[path] = Uint8List.fromList(utf8.encode(pickResult!));
    return path;
  }

  @override
  Future<bool> saveFileFrom(String suggestedName, String path, {String mime = 'application/octet-stream'}) async {
    calls.add('saveFrom:$suggestedName');
    if (saveResult) savedFiles[suggestedName] = fakeFiles[path]!;
    return saveResult;
  }

  @override
  Future<void> releaseExport(String path) async {
    calls.add('release:$path');
    fakeFiles.remove(path);
  }

  /// P05a T8: what "Attach a file" picks (null = cancelled), and what was
  /// saved out.
  PickedFile? pickFileResult;
  final savedFiles = <String, Uint8List>{};

  @override
  Future<PickedFile?> pickFile({required int maxBytes}) async {
    calls.add('pickFile');
    if (pickTooLarge) throw const FileTooLarge();
    return pickFileResult;
  }

  @override
  Future<bool> saveBytes(String suggestedName, Uint8List bytes, {String mime = 'application/octet-stream'}) async {
    calls.add('saveBytes:$suggestedName');
    savedFiles[suggestedName] = bytes;
    return saveResult;
  }

  // --- AccountService (mirrors DriftAccountService's rules) -----------------

  @override
  bool signInAvailable = true;

  /// When set, the next sign-in fails with this message.
  String? signInFailure;
  String? _pendingProvider;

  String _providerOf(SignInRequest r) => switch (r) {
        OAuthSignIn(:final provider) => provider,
        EmailPasswordSignIn() || EmailCodeSignIn() || PasswordResetSignIn() => 'email',
      };

  /// AUTH2: the code the fake "emails"; whether a new account needs one;
  /// a failure for the next register / send code.
  String validCode = '123456';
  bool confirmsEmail = true;
  CodeNotSent? codeFailure;

  @override
  Future<EmailCodeOutcome> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    calls.add('register:$email:${displayName ?? '-'}:${password.length}');
    final f = codeFailure;
    if (f != null) {
      codeFailure = null;
      return f;
    }
    return confirmsEmail ? CodeSent(email) : const NoCodeNeeded();
  }

  @override
  Future<EmailCodeOutcome> sendEmailCode(String email, EmailCodePurpose purpose) async {
    calls.add('sendCode:${purpose.name}:$email');
    final f = codeFailure;
    if (f != null) {
      codeFailure = null;
      return f;
    }
    return CodeSent(email);
  }

  @override
  Future<SignInOutcome> signIn(SignInRequest request) async {
    final provider = _providerOf(request);
    calls.add(switch (request) {
      EmailCodeSignIn(:final code) => 'signIn:code:$code',
      PasswordResetSignIn(:final code, :final newPassword) => 'signIn:reset:$code:${newPassword.length}',
      _ => 'signIn:$provider',
    });
    final f = signInFailure;
    if (f != null) {
      signInFailure = null;
      return SignInFailed(f);
    }
    final code = switch (request) {
      EmailCodeSignIn(:final code) || PasswordResetSignIn(:final code) => code,
      _ => null,
    };
    if (code != null && code != validCode) {
      return const SignInFailed('The code is wrong or has expired. Ask for a new one.',
          kind: AuthFailureKind.wrongCode);
    }
    // ADR-0024: the account's own (locked) profile is unlocked and opened.
    final owned = profiles.where((p) => p.isBound && p.provider == provider).firstOrNull;
    if (owned != null) {
      _setProfile(owned.id, bound: true, provider: provider, signedOut: false);
      activeId = owned.id;
      return SignedIn(owned.asActive(true), switchedProfile: true);
    }
    if (_mine().isEmpty) return _bind(provider, move: true);
    _pendingProvider = provider;
    return NeedsBindChoice(provider: provider);
  }

  @override
  Future<SignInOutcome> completeBind({required bool moveData}) async {
    calls.add('completeBind:$moveData');
    final provider = _pendingProvider!;
    _pendingProvider = null;
    return _bind(provider, move: moveData);
  }

  @override
  Future<void> cancelPendingBind() async {
    calls.add('cancelPendingBind');
    _pendingProvider = null;
  }

  @override
  Future<CommandResult> signOut() async {
    calls.add('signOut');
    // ADR-0024: keep the binding, lock it, move to a guest (create if none).
    final me = profiles.firstWhere((p) => p.id == activeId);
    _setProfile(activeId, bound: true, provider: me.provider, signedOut: true);
    final guest = profiles.where((p) => !p.isBound).firstOrNull;
    if (guest == null) {
      final id = 'guest${_n++}';
      profiles.add(ProfileView(
          id: id, displayName: '', isActive: false, isBound: false));
      _tasks[id] = [];
      activeId = id;
    } else {
      activeId = guest.id;
    }
    return CommandOk(me.id, Version.initial, const []);
  }

  SignInOutcome _bind(String provider, {required bool move}) {
    if (move) {
      _setProfile(activeId, bound: true, provider: provider);
      return SignedIn(profiles.firstWhere((p) => p.id == activeId).asActive(true));
    }
    final id = 'acct${_n++}';
    profiles.add(ProfileView(
        id: id, displayName: '', isActive: false, isBound: true, provider: provider));
    _tasks[id] = [];
    activeId = id;
    return SignedIn(profiles.last.asActive(true), switchedProfile: true);
  }

  void _setProfile(String id,
      {required bool bound, String? provider, bool signedOut = false}) {
    final i = profiles.indexWhere((p) => p.id == id);
    final p = profiles[i];
    profiles[i] = ProfileView(
        id: p.id,
        displayName: p.displayName,
        isActive: p.isActive,
        isBound: bound,
        provider: provider,
        isSignedOut: signedOut,
        accountName: p.accountName,
        email: p.email,
        avatar: p.avatar);
  }

  /// P04 T6: notes changed on another device and pulled by sync (no call is
  /// recorded: this device wrote nothing).
  void pulledNotes(String id, String? notes) => _replace(id, (t) => _copy(t, setNotes: true, notes: notes));

  void _replace(String id, TaskView Function(TaskView) f) {
    final list = _mine();
    final i = list.indexWhere((t) => t.id == id);
    list[i] = f(list[i]);
    _changes.add(null);
  }

  TaskView _copy(TaskView t,
          {String? title,
          String? status,
          TaskScheduleInput? schedule,
          bool setSchedule = false,
          String? orderKey,
          bool setPlace = false,
          String? parentId,
          String? listId,
          bool setColor = false,
          int? colorIndex,
          bool setNotes = false,
          String? notes,
          bool setWhere = false,
          PlaceInput? where,
          List<LinkInput>? links,
          List<ChecklistItem>? checklist,
          List<AttachmentRef>? files,
          bool? lockSubtasks}) =>
      TaskView(
        id: t.id,
        title: title ?? t.title,
        status: status ?? t.status,
        parentId: setPlace ? parentId : t.parentId,
        createdAt: t.createdAt,
        schedule: setSchedule ? schedule : t.schedule,
        listId: setPlace ? listId : t.listId,
        colorIndex: setColor ? colorIndex : t.colorIndex,
        orderKey: orderKey ?? t.orderKey,
        notes: setNotes ? notes : t.notes,
        assigneeId: t.assigneeId,
        changedBy: t.changedBy,
        updatedAt: t.updatedAt,
        place: setWhere ? where : t.place,
        links: links ?? t.links,
        checklist: checklist ?? t.checklist,
        files: files ?? t.files,
        lockSubtasks: lockSubtasks ?? t.lockSubtasks,
      );

  /// The checklists of tasks' times (UX6).
  late final FakeChecklists checklists = FakeChecklists(this);

  /// Lists, moves and colours of the Overview (P03 UX U3).
  late final FakeOverview overview = FakeOverview(this);

  /// Events, calendars and the calendar range (P02 T6b).
  late final FakeCalendar calendar = FakeCalendar(calls);

  /// Reminders and the device's notifications (P02 T7).
  late final FakeReminders reminders = FakeReminders(calls);

  /// The extra times (P06c): the calls only (extra.done:<id>:<bool>, extra.remove:<id>).
  late final FakeExtraTimes extraTimes = FakeExtraTimes(calls);

  /// Habits, targets and measurements (P03 T6a).
  late final FakeHabits habits = FakeHabits(calls);

  /// Focus sessions (P03 T6b).
  late final FakeFocus focus = FakeFocus(calls);

  /// What the focus displays take as "now"; [tick] redraws them.
  Instant now = Instant(DateTime.utc(2026, 11, 9, 2));
  final ticks = StreamController<void>.broadcast();
  void tick(Duration d) {
    now = Instant(now.utc.add(d));
    ticks.add(null);
  }

  /// The focus session found at start (D1).
  FocusLaunch launch = const NoActiveFocus();

  /// Goals and projects (P03 T6c).
  late final FakeGoals goals = FakeGoals(calls);

  /// P05a T8: documents, search and attachments.
  late final FakeDocuments documents = FakeDocuments(calls, tasks: () => _mine());

  /// S5-2: sketches (their entries are in [documents]).
  late final FakeSketches sketches = FakeSketches(calls, documents);

  /// P05b T1: the PDF view (pdfrx is not loaded in widget tests).
  late final FakePdf pdf = FakePdf(calls);

  /// P05b T4: the device's voices.
  late final FakeTts tts = FakeTts(calls);

  void dispose() {
    _changes.close();
    calendar.dispose();
    habits.dispose();
    focus.dispose();
    goals.dispose();
    documents.dispose();
    overview.dispose();
    ticks.close();
  }
}

/// In-memory goals: the calls are recorded and change the views a little
/// (status, trash, milestones, links), so the screens update. Progress is
/// whatever the test puts in the view.
class FakeGoals implements GoalService, GoalQueries {
  FakeGoals(this.calls);
  final List<String> calls;
  final goals = <String, GoalView>{};
  final trashedIds = <String>{};
  CommandFailure? failNext;
  final _changes = StreamController<void>.broadcast();
  var _n = 0;

  void changed() => _changes.add(null);
  void dispose() => _changes.close();

  CommandResult _ok(String id) {
    changed();
    return CommandOk(id, Version.initial, const []);
  }

  CommandFailure? _failure() {
    final f = failNext;
    failNext = null;
    return f;
  }

  GoalView copy(GoalView g,
          {String? title, GoalState? status, List<MilestoneView>? milestones, List<GoalLinkView>? links, bool? trashed}) =>
      GoalView(
        id: g.id,
        kind: g.kind,
        title: title ?? g.title,
        description: g.description,
        status: status ?? g.status,
        startDate: g.startDate,
        targetDate: g.targetDate,
        isTrashed: trashed ?? g.isTrashed,
        milestones: milestones ?? g.milestones,
        links: links ?? g.links,
        progressBasis: g.progressBasis,
        progress: g.progress,
      );

  CommandResult _change(String call, String id, GoalView Function(GoalView) f) {
    calls.add(call);
    final e = _failure();
    if (e != null) return e;
    goals[id] = f(goals[id]!);
    return _ok(id);
  }

  @override
  Future<CommandResult> create(
      {required GoalKindInput kind, required String title, String? description, LocalDate? startDate, LocalDate? targetDate}) async {
    calls.add('goal.create:${kind.name}:$title:$description:$startDate:$targetDate');
    final e = _failure();
    if (e != null) return e;
    final id = 'g${_n++}';
    goals[id] = GoalView(
        id: id, kind: kind, title: title, description: description, status: GoalState.active, startDate: startDate, targetDate: targetDate);
    return _ok(id);
  }

  @override
  Future<CommandResult> update(String id, {required String title, String? description, LocalDate? startDate, LocalDate? targetDate}) async =>
      _change('goal.update:$id:$title:$description:$startDate:$targetDate', id, (g) => copy(g, title: title));

  @override
  Future<CommandResult> setStatus(String id, GoalState status) async =>
      _change('goal.status:$id:${status.name}', id, (g) => copy(g, status: status));

  @override
  Future<CommandResult> trash(String id) async {
    trashedIds.add(id);
    return _change('goal.trash:$id', id, (g) => copy(g, trashed: true));
  }

  @override
  Future<CommandResult> restore(String id) async {
    trashedIds.remove(id);
    return _change('goal.restore:$id', id, (g) => copy(g, trashed: false));
  }

  @override
  Future<CommandResult> addMilestone(String goalId, String title, {LocalDate? dueDate}) async =>
      _change('goal.milestone.add:$goalId:$title:$dueDate', goalId,
          (g) => copy(g, milestones: [...g.milestones, MilestoneView(id: 'm${_n++}', title: title, dueDate: dueDate)]));

  @override
  Future<CommandResult> updateMilestone(String goalId, String milestoneId, {required String title, LocalDate? dueDate}) async =>
      _change('goal.milestone.update:$goalId:$milestoneId:$title:$dueDate', goalId, (g) => g);

  @override
  Future<CommandResult> setMilestoneDone(String goalId, String milestoneId, {required bool done}) async =>
      _change('goal.milestone.done:$goalId:$milestoneId:$done', goalId,
          (g) => copy(g, milestones: [
                for (final m in g.milestones)
                  m.id == milestoneId ? MilestoneView(id: m.id, title: m.title, dueDate: m.dueDate, isCompleted: done) : m,
              ]));

  @override
  Future<CommandResult> removeMilestone(String goalId, String milestoneId) async =>
      _change('goal.milestone.remove:$goalId:$milestoneId', goalId,
          (g) => copy(g, milestones: [for (final m in g.milestones) if (m.id != milestoneId) m]));

  @override
  Future<CommandResult> link(String goalId, GoalItemType type, String itemId) async =>
      _change('goal.link:$goalId:${type.name}:$itemId', goalId,
          (g) => copy(g, links: [...g.links, GoalLinkView(itemType: type, itemId: itemId, title: itemId, state: LinkedItemState.open)]));

  @override
  Future<CommandResult> unlink(String goalId, GoalItemType type, String itemId) async =>
      _change('goal.unlink:$goalId:${type.name}:$itemId', goalId,
          (g) => copy(g, links: [for (final l in g.links) if (!(l.itemType == type && l.itemId == itemId)) l]));

  @override
  Stream<List<GoalView>> watchGoals({bool includeArchived = false}) async* {
    List<GoalView> read() => [
          for (final g in goals.values)
            if (!trashedIds.contains(g.id) && (includeArchived || g.status != GoalState.archived)) g
        ];
    yield read();
    await for (final _ in _changes.stream) {
      yield read();
    }
  }

  @override
  Future<GoalView?> goal(String id) async => goals[id];

  @override
  Future<List<GoalView>> goalsOf(GoalItemType type, String itemId) async => [
        for (final g in goals.values)
          if (!trashedIds.contains(g.id) && g.links.any((l) => l.itemType == type && l.itemId == itemId)) g
      ];

  @override
  Future<List<GoalView>> trashed() async => [for (final id in trashedIds) goals[id]!];
}

/// In-memory focus sessions: the calls are recorded and the active session
/// follows them, with times from [clock].
class FakeFocus implements FocusService, FocusQueries {
  FakeFocus(this.calls);
  final List<String> calls;
  FocusSessionView? active;
  CommandFailure? failNext;

  /// UX2: the counted sessions, and the titles of the tasks still there.
  final entries = <FocusEntry>[];
  final titles = <String, String>{};

  Stream<T> _live<T>(T Function() read) async* {
    yield read();
    yield* _changes.stream.map((_) => read());
  }

  @override
  Stream<FocusStatsView> watchStats(LocalDate today) => _live(() => FocusStatsView.of([...entries], today, {...titles}));

  @override
  Stream<TaskFocusView> watchTaskFocus(String taskId) =>
      _live(() => TaskFocusView.of([for (final e in entries) if (e.taskId == taskId) e]));
  late Instant Function() clock;
  final _changes = StreamController<void>.broadcast();
  var _n = 0;

  void changed() => _changes.add(null);
  void dispose() => _changes.close();

  CommandResult _ok(String id) {
    changed();
    return CommandOk(id, Version.initial, const []);
  }

  CommandFailure? _failure() {
    final f = failNext;
    failNext = null;
    return f;
  }

  FocusSessionView _with(FocusSessionView s, {FocusSessionStatus? status, Duration? pausedTotal, Instant? pausedAt, bool clearPause = false}) =>
      FocusSessionView(
        id: s.id,
        mode: s.mode,
        status: status ?? s.status,
        startedAt: s.startedAt,
        taskId: s.taskId,
        taskTitle: s.taskTitle,
        occurrenceDate: s.occurrenceDate,
        planned: s.planned,
        pausedTotal: pausedTotal ?? s.pausedTotal,
        pausedAt: clearPause ? null : (pausedAt ?? s.pausedAt),
      );

  @override
  Future<CommandResult> start(
      {required FocusSessionMode mode, Duration? planned, String? taskId, LocalDate? occurrenceDate}) async {
    calls.add('focus.start:${mode.name}:${planned?.inMinutes}:$taskId:$occurrenceDate');
    final f = _failure();
    if (f != null) return f;
    final id = 'fs${_n++}';
    active = FocusSessionView(
        id: id, mode: mode, status: FocusSessionStatus.running, startedAt: clock(), taskId: taskId, taskTitle: taskId, planned: planned, occurrenceDate: occurrenceDate);
    return _ok(id);
  }

  @override
  Future<CommandResult> pause(String id) async {
    calls.add('focus.pause:$id');
    active = _with(active!, status: FocusSessionStatus.paused, pausedAt: clock());
    return _ok(id);
  }

  @override
  Future<CommandResult> resume(String id) async {
    calls.add('focus.resume:$id');
    final s = active!;
    active = _with(s,
        status: FocusSessionStatus.running, pausedTotal: s.pausedTotal + clock().utc.difference(s.pausedAt!.utc), clearPause: true);
    return _ok(id);
  }

  @override
  Future<CommandResult> end(String id, {required bool count}) async {
    calls.add('focus.end:$id:$count');
    final s = active;
    if (count && s != null) {
      final now = clock();
      final day = s.startedAt.utc.toLocal();
      entries.add(FocusEntry(
          sessionId: s.id,
          taskId: s.taskId,
          day: LocalDate(day.year, day.month, day.day),
          start: s.startedAt,
          end: now,
          focused: s.focusTimeAt(now)));
    }
    active = null;
    return _ok(id);
  }

  @override
  Future<CommandResult> cancel(String id) async {
    calls.add('focus.cancel:$id');
    active = null;
    return _ok(id);
  }

  @override
  Future<FocusLaunch> recoverOnLaunch() async => const NoActiveFocus();

  @override
  Future<CommandResult> resolveOverdue(String id, OverdueChoice choice) async {
    calls.add('focus.overdue:$id:${choice.name}');
    active = null;
    return _ok(id);
  }

  @override
  Stream<FocusSessionView?> watchActive() async* {
    yield active;
    await for (final _ in _changes.stream) {
      yield active;
    }
  }

  @override
  Future<List<FocusSessionView>> unrecoverable() async => const [];
}

/// In-memory tracking views. Writes are recorded in the shared [calls] and
/// change the views a little, so the screens update; a test sets [views].
class FakeHabits implements HabitService, HabitQueries {
  FakeHabits(this.calls);
  final List<String> calls;
  final views = <String, TrackingView>{};
  CommandFailure? failNext;

  /// Dates whose period is closed: a measurement there needs confirmation.
  final closedDates = <LocalDate>{};

  final _changes = StreamController<void>.broadcast();
  void changed() => _changes.add(null);
  void dispose() => _changes.close();

  CommandResult _ok(String id) {
    changed();
    return CommandOk(id, Version.initial, const []);
  }

  CommandFailure? _failure() {
    final f = failNext;
    failNext = null;
    return f;
  }

  TrackingView _view(String id) => views[id] ?? TrackingView(taskId: id, title: id, isHabit: false, isRepeating: false);

  /// U-D13: the profile's choice for measured tasks completed by hand.
  ManualResults manual = ManualResults.target;

  @override
  Future<ManualResults> manualResults() async => manual;

  @override
  Future<CommandResult> setManualResults(ManualResults value) async {
    calls.add('habit.manualResults:${value.name}');
    final f = _failure();
    if (f != null) return f;
    manual = value;
    return _ok('profile');
  }

  TrackingView copy(TrackingView v,
          {bool? isHabit, TargetInput? target, bool clearTarget = false, CompletionMode? completion}) =>
      TrackingView(
        taskId: v.taskId,
        title: v.title,
        isHabit: isHabit ?? v.isHabit,
        isRepeating: v.isRepeating,
        target: clearTarget ? null : (target ?? v.target),
        completion: clearTarget ? CompletionMode.manual : (completion ?? v.completion),
        trackedSince: v.trackedSince,
        current: v.current,
        results: v.results,
        measurements: v.measurements,
        rate30: v.rate30,
        rateAll: v.rateAll,
        streak: v.streak,
        isCompleteNow: v.isCompleteNow,
      );

  @override
  Future<CommandResult> setHabit(String taskId, {required bool isHabit}) async {
    calls.add('habit:$taskId:$isHabit');
    final f = _failure();
    if (f != null) return f;
    views[taskId] = copy(_view(taskId), isHabit: isHabit);
    return _ok(taskId);
  }

  @override
  Future<CommandResult> setTarget(String taskId, TargetInput? target) async {
    calls.add('target:$taskId:${target == null ? 'none' : '${target.kind.name},${target.min},${target.max},${target.unit},${target.aggregation.name}'}');
    final f = _failure();
    if (f != null) return f;
    views[taskId] = copy(_view(taskId), target: target, clearTarget: target == null);
    return _ok(taskId);
  }

  @override
  Future<CommandResult> setCompletion(String taskId, CompletionMode mode) async {
    calls.add('completion:$taskId:${mode.name}');
    final f = _failure();
    if (f != null) return f;
    views[taskId] = copy(_view(taskId), completion: mode);
    return _ok(taskId);
  }

  @override
  Future<CommandResult> recordMeasurement(String taskId, double value,
      {LocalDate? date, String? note, bool confirmClosed = false}) async {
    calls.add('measure:$taskId:$value:$date:$note:$confirmClosed');
    final f = _failure();
    if (f != null) return f;
    if (date != null && closedDates.contains(date) && !confirmClosed) {
      return const CommandFailure(CommandFailureKind.validationFailed, reason: closedPeriodNeedsConfirmation);
    }
    return _ok('m-$taskId');
  }

  @override
  Future<CommandResult> correctMeasurement(String measurementId, double? value,
      {String? note, bool confirmClosed = false}) async {
    calls.add('correct:$measurementId:$value:$confirmClosed');
    final f = _failure();
    if (f != null) return f;
    return _ok(measurementId);
  }

  @override
  Future<int> closePeriods({String? taskId}) async {
    calls.add('close:$taskId');
    return 0;
  }

  Stream<T> _follow<T>(T Function() read) async* {
    yield read();
    await for (final _ in _changes.stream) {
      yield read();
    }
  }

  @override
  Future<TrackingView?> tracking(String taskId) async => views[taskId];

  @override
  Stream<TrackingView?> watchTracking(String taskId) => _follow(() => views[taskId] ?? _view(taskId));

  @override
  Stream<List<TrackingView>> watchHabits() => _follow(() => [for (final v in views.values) if (v.isHabit) v]);

  @override
  Stream<List<TrackingView>> watchTracked() =>
      _follow(() => [for (final v in views.values) if (v.isHabit || v.target != null) v]);
}

/// In-memory events, calendars and calendar range. Writes are recorded in
/// the shared [calls] list; the range shown is whatever [range] is set to.
class FakeCalendar implements EventService, CalendarQueries {
  FakeCalendar(this.calls);
  final List<String> calls;

  CalendarRange range = const CalendarRange(events: [], tasks: [], conflicts: []);
  final calendars = <CalendarView>[];
  final events = <String, EventDetails>{};
  CommandFailure? failNext;

  /// Every range a view asked for, as `from..to`.
  final ranges = <String>[];

  final _changes = StreamController<void>.broadcast();
  var _n = 0;

  /// Re-emits the range and the calendars (after a test changed them).
  void changed() => _changes.add(null);

  CommandResult _ok(String id) {
    _changes.add(null);
    return CommandOk(id, Version.initial, const []);
  }

  CommandFailure? _failure() {
    final f = failNext;
    failNext = null;
    return f;
  }

  @override
  Stream<CalendarRange> watchRange(LocalDate from, LocalDate to) async* {
    ranges.add('$from..$to');
    yield range;
    await for (final _ in _changes.stream) {
      yield range;
    }
  }

  // --- EventService -----------------------------------------------------------
  @override
  Future<CommandResult> create(EventInput input) async {
    calls.add('event.create:${describeEvent(input)}');
    final f = _failure();
    if (f != null) return f;
    final id = 'ev${_n++}';
    events[id] = EventDetails(id: id, input: input, isCancelled: false);
    return _ok(id);
  }

  @override
  Future<CommandResult> update(String eventId, EventInput input) async {
    calls.add('event.update:$eventId:${describeEvent(input)}');
    final f = _failure();
    if (f != null) return f;
    events[eventId] = EventDetails(id: eventId, input: input, isCancelled: events[eventId]?.isCancelled ?? false);
    return _ok(eventId);
  }

  @override
  Future<CommandResult> setCancelled(String eventId, {required bool cancelled}) async {
    calls.add('event.cancelled:$eventId:$cancelled');
    return _failure() ?? _ok(eventId);
  }

  @override
  Future<CommandResult> trash(String id) async {
    calls.add(id.startsWith('cal') ? 'calendar.trash:$id' : 'event.trash:$id');
    final f = _failure();
    if (f != null) return f;
    calendars.removeWhere((c) => c.id == id);
    return _ok(id);
  }

  @override
  Future<CommandResult> restore(String eventId) async {
    calls.add('event.restore:$eventId');
    return _failure() ?? _ok(eventId);
  }

  @override
  Future<CommandResult> changeOccurrence(String eventId, LocalDate originalDate, EventOccurrenceChange? change) async {
    final what = switch (change) {
      null => 'undo',
      SkipEventOccurrence() => 'skip',
      CancelEventOccurrence() => 'cancel',
      MoveEventOccurrence(:final toDate, :final toTime, :final minutes) =>
          'move>$toDate${toTime == null ? '' : '@$toTime'}${minutes == null ? '' : '+${minutes}min'}',
      EditEventOccurrence(:final title, :final location, :final notes) =>
        'edit>$title${location == null ? '' : '@$location'}${notes == null ? '' : '~$notes'}',
    };
    calls.add('event.change:$eventId@$originalDate:$what');
    return _failure() ?? _ok(eventId);
  }

  @override
  Future<EventDetails?> details(String eventId) async => events[eventId];

  // --- Calendars --------------------------------------------------------------
  // CalendarService's create/update clash with EventService's, so the port is
  // the adapter [calendarService] over the methods below.
  late final CalendarService calendarService = _CalendarPort(this);

  Stream<List<CalendarView>> watchCalendars() async* {
    yield List.of(calendars);
    await for (final _ in _changes.stream) {
      yield List.of(calendars);
    }
  }

  Future<CommandResult> createCalendar(String name, int color) async {
    calls.add('calendar.create:$name:${color.toRadixString(16)}');
    final f = _failure();
    if (f != null) return f;
    final id = 'cal${_n++}';
    calendars.add(CalendarView(id: id, name: name, color: color));
    return _ok(id);
  }

  Future<CommandResult> updateCalendar(String id, String? name, int? color) async {
    calls.add('calendar.update:$id:$name:${color?.toRadixString(16)}');
    final f = _failure();
    if (f != null) return f;
    final i = calendars.indexWhere((c) => c.id == id);
    final c = calendars[i];
    calendars[i] = CalendarView(id: id, name: name ?? c.name, color: color ?? c.color);
    return _ok(id);
  }

  void dispose() => _changes.close();
}

/// [CalendarService] over [FakeCalendar] (its own create/update signatures).
class _CalendarPort implements CalendarService {
  _CalendarPort(this.f);
  final FakeCalendar f;
  @override
  Future<CommandResult> create(String name, {int color = 0xFF00897B}) => f.createCalendar(name, color);
  @override
  Future<CommandResult> update(String calendarId, {String? name, int? color}) =>
      f.updateCalendar(calendarId, name, color);
  @override
  Future<CommandResult> trash(String calendarId) => f.trash(calendarId);
  @override
  Stream<List<CalendarView>> watchCalendars() => f.watchCalendars();
}

/// In-memory reminders and device notifications. Writes are recorded in the
/// shared calls list as `reminders:<task|event>:<id>:<list>` and
/// `notify:<what>`.
class FakeReminders implements ReminderService, ReminderScheduler {
  FakeReminders(this.calls);
  final List<String> calls;
  final stored = <String, List<ReminderInput>>{};
  CommandFailure? failNext;

  ReminderStatus deviceStatus = const ReminderStatus(supported: true, allowed: true);

  /// What the permission prompt answers.
  bool grant = true;

  @override
  Future<CommandResult> setReminders(ReminderSubject subject, String id, List<ReminderInput> reminders) async {
    calls.add('reminders:${subject.name}:$id:${describeReminders(reminders)}');
    final f = failNext;
    failNext = null;
    if (f != null) return f;
    stored['${subject.name}:$id'] = List.of(reminders);
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<List<ReminderInput>> remindersOf(ReminderSubject subject, String id) async =>
      List.of(stored['${subject.name}:$id'] ?? const []);

  @override
  Future<void> sync(List<PlannedReminder> planned) async => calls.add('notify:sync:${planned.length}');

  @override
  Future<ReminderStatus> status() async => deviceStatus;

  @override
  Future<bool> requestPermission() async {
    calls.add('notify:ask');
    if (grant) deviceStatus = ReminderStatus(supported: true, allowed: true, exactAllowed: deviceStatus.exactAllowed);
    return grant;
  }

  @override
  Future<void> requestExact() async {
    calls.add('notify:exact');
    deviceStatus = const ReminderStatus(supported: true, allowed: true, exactAllowed: true);
  }
}

/// "10m,at:2026-11-10T02:00:00.000Z", or "none".
String describeReminders(List<ReminderInput> list) => list.isEmpty
    ? 'none'
    : list
        .map((r) => switch (r) {
              RemindMinutesBefore(:final minutes) => '${minutes}m',
              RemindAtInstant(:final at) => 'at:${at.utc.toIso8601String()}',
            })
        .join(',');

/// A compact form of an event input for [FakeWorld.calls].
String describeEvent(EventInput e) {
  final r = e.repeat;
  return '${e.title}|${e.start}|${e.end ?? '-'}|${e.location ?? '-'}|${e.calendarId ?? '-'}|'
      '${r == null ? '-' : '${r.frequency.name}/${r.interval}'}';
}

extension on ProfileView {
  ProfileView asActive(bool active) => ProfileView(
        id: id,
        displayName: displayName,
        isActive: active,
        isBound: isBound,
        provider: provider,
        isSignedOut: isSignedOut,
        accountName: accountName,
        email: email,
        avatar: avatar,
      );
}

TaskView task(String id, String title,
        {String? parent, String status = 'inbox', TaskScheduleInput? schedule, String? list, int? color, String? assignee, String? changedBy}) =>
    TaskView(
        assigneeId: assignee,
        changedBy: changedBy,
        updatedAt: changedBy == null ? null : DateTime.utc(2026, 11, 9, 3, 42),
        id: id,
        title: title,
        status: status,
        parentId: parent,
        createdAt: DateTime(2026),
        schedule: schedule,
        listId: list,
        colorIndex: color);

/// A compact, comparable form of a schedule input for [FakeWorld.calls].
String describeInput(TaskScheduleInput? s) {
  if (s == null) return 'none';
  final r = s.repeat;
  final repeat = r == null
      ? '-'
      : '${r.frequency.name}/${r.interval}/'
          '${r.weekdays == null ? '-' : (r.weekdays!.toList()..sort((a, b) => a.index - b.index)).map((d) => d.name).join('+')}/'
          '${switch (r.end) { RepeatForever() => 'forever', RepeatUntil(:final date) => 'until $date', RepeatTimes(:final count) => '$count times' }}/'
          '${r.monthEnd.name}/${r.weekStart.name}';
  return 'start=${s.start ?? '-'};end=${s.end ?? '-'};due=${s.deadline ?? '-'};repeat=$repeat';
}

/// The fixed "today" of widget tests (a Monday).
final testToday = LocalDate(2026, 11, 9);

/// The device zone of widget tests.
const testZone = 'Asia/Ho_Chi_Minh';

ProfileView profile(String id, String name,
        {bool bound = false, String? provider, String? accountName, String? email, Uint8List? avatar}) =>
    ProfileView(
        id: id,
        displayName: name,
        isActive: false,
        isBound: bound,
        provider: provider,
        accountName: accountName,
        email: email,
        avatar: avatar);

/// The full app with the ports overridden by [world].
Widget appWith(FakeWorld world,
        {StorageNotice? notice,
        SyncService? sync,
        SpaceService? spaces,
        SharingService? sharing,
        SpaceSyncRunner? spaceSync,
        // AUTH4: none by default, so a test chooses (the app picks at random).
        NinhBinhPainting? painting,
        List<Override> extra = const []}) =>
    ProviderScope(
      overrides: [
        headerPaintingProvider.overrideWithValue(painting),
        syncServiceProvider.overrideWithValue(sync),
        spaceServiceProvider.overrideWithValue(spaces),
        sharingServiceProvider.overrideWithValue(sharing),
        spaceSyncProvider.overrideWithValue(spaceSync),
        taskQueriesProvider.overrideWithValue(world),
        taskServiceProvider.overrideWithValue(world),
        profileServiceProvider.overrideWithValue(world),
        accountServiceProvider.overrideWithValue(world),
        dataTransferServiceProvider.overrideWithValue(world),
        fileGatewayProvider.overrideWithValue(world),
        settingsServiceProvider.overrideWithValue(world),
        taskSchedulingProvider.overrideWithValue(world),
        agendaQueriesProvider.overrideWithValue(world),
        zoneCatalogProvider.overrideWithValue(world),
        // UX22: the app opens day and week fitting the height; most tests
        // here were written for the zoomed grid (48 px an hour).
        calendarOpeningHourHeightProvider.overrideWithValue(world.calendarOpeningHourHeight),
        deviceZoneProvider.overrideWithValue(testZone),
        todayProvider.overrideWithValue(() => testToday),
        nowProvider.overrideWithValue(() => DateTime(testToday.year, testToday.month, testToday.day, 10)),
        eventServiceProvider.overrideWithValue(world.calendar),
        calendarServiceProvider.overrideWithValue(world.calendar.calendarService),
        calendarQueriesProvider.overrideWithValue(world.calendar),
        extraTimesProvider.overrideWithValue(world.extraTimes),
        taskChecklistsProvider.overrideWithValue(world.checklists),
        reminderServiceProvider.overrideWithValue(world.reminders),
        reminderSchedulerProvider.overrideWithValue(world.reminders),
        habitServiceProvider.overrideWithValue(world.habits),
        habitQueriesProvider.overrideWithValue(world.habits),
        focusServiceProvider.overrideWithValue(world.focus..clock = () => world.now),
        focusQueriesProvider.overrideWithValue(world.focus),
        focusClockProvider.overrideWithValue(() => world.now),
        focusTickerProvider.overrideWithValue(() => world.ticks.stream),
        focusLaunchProvider.overrideWithValue(world.launch),
        goalServiceProvider.overrideWithValue(world.goals),
        goalQueriesProvider.overrideWithValue(world.goals),
        documentServiceProvider.overrideWithValue(world.documents),
        documentQueriesProvider.overrideWithValue(world.documents),
        searchQueriesProvider.overrideWithValue(world.documents),
        attachmentServiceProvider.overrideWithValue(world.documents),
        sketchServiceProvider.overrideWithValue(world.sketches),
        sketchQueriesProvider.overrideWithValue(world.sketches),
        pdfViewBuilderProvider.overrideWithValue(world.pdf.build),
        ttsPortProvider.overrideWithValue(world.tts),
        overviewServiceProvider.overrideWithValue(world.overview),
        overviewQueriesProvider.overrideWithValue(world.overview),
        storageNoticeProvider.overrideWithValue(notice),
        ...extra,
      ],
      child: const LifeFlowApp(),
    );

/// UX6: a checklist as recorded: lines joined by |, a ticked one as [x]line.
String describeChecklist(List<ChecklistItem> items) => items.map((i) => '${i.done ? '[x]' : ''}${i.text}').join('|');

/// UX6 (ADR-0117): the checklists of tasks' times, kept like the store does
/// (a time follows its task's list with its own ticks, or has its own list).
/// Calls: cl.tick:<time>:<itemId>:<done>, cl.own:<time>:<lines or ->.
class FakeChecklists implements TaskChecklists {
  FakeChecklists(this.world);
  final FakeWorld world;

  /// One time's row: its own list, ticks, notes, place, subtasks.
  final rows = <ChecklistTime, ({List<ChecklistItem>? items, Set<String> ticked})>{};

  /// UX8: what differs per time, by layer: notes / place / subtasks / items.
  final timeFields = <ChecklistTime, Map<String, Object?>>{};
  final seriesFields = <String, Map<String, Object?>>{};

  /// UX9: the subtasks ticked for one time.
  final doneSubtasks = <ChecklistTime, Set<String>>{};

  @override
  Future<CommandResult> tickSubtask(ChecklistTime time, String subtaskId, {required bool done}) async {
    world.calls.add('tv.subtick:$time:$subtaskId:$done');
    final s = doneSubtasks[time] ??= {};
    done ? s.add(subtaskId) : s.remove(subtaskId);
    world._changes.add(null);
    return CommandOk(time.taskId, Version.initial, const []);
  }

  static String seriesKey(ChecklistTime t) => '${t.taskId}#${t.extraId ?? 'rule'}';

  List<ChecklistItem> _taskList(String taskId) =>
      world._mine().where((t) => t.id == taskId).firstOrNull?.checklist ?? const [];
  TaskView? _task(String taskId) => world._mine().where((t) => t.id == taskId).firstOrNull;

  TimeValue<T?> _layered<T>(ChecklistTime time, String field, T? task, TimeLayer at) {
    final o = at == TimeLayer.occurrence ? (timeFields[time]?[field] as T?) : null;
    if (o != null) return TimeValue(o, TimeLayer.occurrence);
    final s = time.hasSeries ? (seriesFields[seriesKey(time)]?[field] as T?) : null;
    if (s != null) return TimeValue(s, TimeLayer.series);
    return TimeValue(task, TimeLayer.task);
  }

  TimeChecklist _checklist(ChecklistTime time, TimeLayer at) {
    final r = at == TimeLayer.occurrence ? rows[time] : null;
    if (r?.items != null) return TimeChecklist(items: r!.items!, from: TimeLayer.occurrence);
    final series = time.hasSeries ? (seriesFields[seriesKey(time)]?['items'] as List<ChecklistItem>?) : null;
    final ticked = r?.ticked ?? const {};
    return TimeChecklist(
      items: [for (final i in series ?? _taskList(time.taskId)) time.ownTicks ? i.copyWith(done: ticked.contains(i.id)) : i],
      from: series != null ? TimeLayer.series : TimeLayer.task,
    );
  }

  TimeChecklist read(ChecklistTime time) => _checklist(time, TimeLayer.occurrence);

  TimeDetails details(ChecklistTime time, TimeLayer at) {
    final t = _task(time.taskId);
    return TimeDetails(
      notes: _layered<String>(time, 'notes', t?.notes, at),
      place: _layered<PlaceInput>(time, 'place', t?.place, at),
      subtasks: _layered<List<String>>(time, 'subtasks', null, at),
      checklist: _checklist(time, at),
      doneSubtasks: at == TimeLayer.occurrence ? {...?doneSubtasks[time]} : const {},
    );
  }

  @override
  Stream<TimeChecklist> watch(ChecklistTime time) async* {
    yield read(time);
    yield* world._changes.stream.map((_) => read(time));
  }

  @override
  Stream<TimeDetails> watchDetails(ChecklistTime time, {TimeLayer at = TimeLayer.occurrence}) async* {
    yield details(time, at);
    yield* world._changes.stream.map((_) => details(time, at));
  }

  @override
  Future<CommandResult> tick(ChecklistTime time, String itemId, {required bool done}) async {
    world.calls.add('cl.tick:$time:$itemId:$done');
    final r = rows[time];
    if (r?.items != null) {
      rows[time] = (items: [for (final i in r!.items!) i.id == itemId ? i.copyWith(done: done) : i], ticked: const {});
    } else {
      final s = {...?r?.ticked};
      done ? s.add(itemId) : s.remove(itemId);
      rows[time] = (items: null, ticked: s);
    }
    world._changes.add(null);
    return CommandOk(time.taskId, Version.initial, const []);
  }

  @override
  Future<CommandResult> setOwn(ChecklistTime time, List<ChecklistItem>? items, {TimeLayer layer = TimeLayer.occurrence}) async {
    final where = layer == TimeLayer.series ? 'series' : '$time';
    world.calls.add('cl.own:$where:${items == null ? '-' : describeChecklist(items)}');
    if (layer == TimeLayer.series) {
      (seriesFields[seriesKey(time)] ??= {})['items'] = items;
    } else {
      final r = rows[time];
      rows[time] = items == null
          ? (items: null, ticked: {for (final i in r?.items ?? const <ChecklistItem>[]) if (i.done) i.id})
          : (items: items, ticked: const {});
    }
    world._changes.add(null);
    return CommandOk(time.taskId, Version.initial, const []);
  }

  Future<CommandResult> _set(ChecklistTime time, TimeLayer layer, String field, Object? value, String shown) async {
    world.calls.add('tv.$field:${layer.name}:$shown');
    final m = layer == TimeLayer.series ? (seriesFields[seriesKey(time)] ??= {}) : (timeFields[time] ??= {});
    m[field] = value;
    world._changes.add(null);
    return CommandOk(time.taskId, Version.initial, const []);
  }

  @override
  Future<CommandResult> setNotes(ChecklistTime time, TimeLayer layer, String? notes) =>
      _set(time, layer, 'notes', notes, notes ?? '-');

  @override
  Future<CommandResult> setPlace(ChecklistTime time, TimeLayer layer, PlaceInput? place) =>
      _set(time, layer, 'place', place?.normalized(), place?.normalized()?.summary ?? '-');

  @override
  Future<CommandResult> setSubtasks(ChecklistTime time, TimeLayer layer, List<String>? subtaskIds) =>
      _set(time, layer, 'subtasks', subtaskIds, subtaskIds?.join('|') ?? '-');

  @override
  Future<List<EarlierChecklist>> earlier(String taskId, {ChecklistTime? except, int limit = 20}) async => [
        for (final e in rows.entries)
          if (e.key.taskId == taskId && e.key != except && e.value.items != null)
            EarlierChecklist(time: e.key, items: [for (final i in e.value.items!) i.copyWith(done: false)]),
      ];
}

/// P06c: extra times, recording the calls.
class FakeExtraTimes implements ExtraTimes {
  FakeExtraTimes(this.calls);
  final List<String> calls;
  CommandFailure? failNext;
  CommandResult _ok(String id) => CommandOk(id, Version.initial, const []);

  @override
  Future<CommandResult> add(ExtraTimeSubject subject, String subjectId, ExtraTimeInput time) async {
    calls.add('extra.add:${subject.name}:$subjectId:${describeInput(TaskScheduleInput(start: time.start, end: time.end))}');
    if (failNext case final f?) {
      failNext = null;
      return f;
    }
    return _ok(subjectId);
  }

  @override
  Future<CommandResult> change(String extraId, ExtraTimeInput time) async {
    calls.add('extra.change:$extraId:${describeInput(TaskScheduleInput(start: time.start, end: time.end))}');
    return _ok(extraId);
  }

  @override
  Future<CommandResult> remove(String extraId) async {
    calls.add('extra.remove:$extraId');
    return _ok(extraId);
  }

  @override
  Future<CommandResult> setDone(String extraId, {required bool done}) async {
    calls.add('extra.done:$extraId:$done');
    return _ok(extraId);
  }

  @override
  Future<CommandResult> changeTaskOccurrence(String extraId, LocalDate originalDate, OccurrenceChange? change) async {
    final what = switch (change) {
      null => 'undo',
      SkipThisOccurrence() => 'skip',
      MoveThisOccurrence(:final toDate, :final toTime, :final minutes) =>
          'move>$toDate${toTime == null ? '' : '@$toTime'}${minutes == null ? '' : '+${minutes}min'}',
    };
    calls.add('extra.change:$extraId@$originalDate:$what');
    return _ok(extraId);
  }

  @override
  Future<CommandResult> changeEventOccurrence(String extraId, LocalDate originalDate, EventOccurrenceChange? change) async {
    final what = switch (change) {
      null => 'undo',
      SkipEventOccurrence() => 'skip',
      CancelEventOccurrence() => 'cancel',
      MoveEventOccurrence(:final toDate, :final toTime, :final minutes) =>
          'move>$toDate${toTime == null ? '' : '@$toTime'}${minutes == null ? '' : '+${minutes}min'}',
      EditEventOccurrence(:final title, :final location, :final notes) =>
        'edit>$title${location == null ? '' : '@$location'}${notes == null ? '' : '~$notes'}',
    };
    calls.add('extra.change:$extraId@$originalDate:$what');
    return _ok(extraId);
  }

  @override
  Future<CommandResult> setOccurrenceDone(String extraId, LocalDate originalDate, {required bool done}) async {
    calls.add('extra.occurrenceDone:$extraId@$originalDate:$done');
    return _ok(extraId);
  }

  final stored = <String, List<ExtraTimeView>>{};
  @override
  Future<List<ExtraTimeView>> of(ExtraTimeSubject subject, String subjectId) async =>
      stored['${subject.name}:$subjectId'] ?? const [];
}

/// The Overview's ports. Order keys are positions in one global [order], so
/// a move only repositions an id (calls: `list.*`, `task.move`, `event.move`,
/// `task.color`, `event.color`).
class FakeOverview implements OverviewService, OverviewQueries {
  FakeOverview(this.world);
  final FakeWorld world;
  List<String> get calls => world.calls;
  CommandFailure? failNext;
  final lists = <TaskListView>[];
  final events = <OverviewEventView>[];
  final order = <String>[];
  final _trashed = <String, (TaskListView, List<TaskView>, List<OverviewEventView>)>{};
  final _changes = StreamController<void>.broadcast();
  var _n = 0;

  String keyOf(String id) {
    if (!order.contains(id)) order.add(id);
    return 'k${order.indexOf(id).toString().padLeft(5, '0')}';
  }

  TaskView keyed(TaskView t) => world._copy(t, orderKey: keyOf(t.id));

  void _changed() {
    _changes.add(null);
    world._changes.add(null);
  }

  CommandResult? _failure() {
    final f = failNext ?? world._failure();
    failNext = null;
    return f;
  }

  static String describe(ItemPlace p) {
    final where = p.parentId != null
        ? 'under:${p.parentId}'
        : p.listId != null
            ? 'in:${p.listId}'
            : 'loose';
    return '$where@${p.afterId}';
  }

  List<TaskListView> _lists() => [
        for (var i = 0; i < lists.length; i++)
          TaskListView(
              id: lists[i].id,
              title: lists[i].title,
              colorIndex: lists[i].colorIndex,
              orderKey: 'k${i.toString().padLeft(5, '0')}')
      ];

  List<OverviewEventView> _events() => [
        for (final e in events)
          OverviewEventView(
              id: e.id,
              title: e.title,
              listId: e.listId,
              colorIndex: e.colorIndex,
              orderKey: keyOf(e.id),
              isCancelled: e.isCancelled,
              schedule: e.schedule)
      ];

  @override
  Stream<List<TaskListView>> watchLists() async* {
    yield _lists();
    await for (final _ in _changes.stream) {
      yield _lists();
    }
  }

  @override
  Stream<List<OverviewEventView>> watchEvents() async* {
    yield _events();
    await for (final _ in _changes.stream) {
      yield _events();
    }
  }

  /// Puts [id] right after the place's afterId, or first among its siblings.
  void _place(String id, ItemPlace p) {
    final tasks = world._mine();
    final siblings = [
      for (final t in tasks)
        if (t.id != id &&
            (p.parentId != null ? t.parentId == p.parentId : t.parentId == null && t.listId == p.listId))
          t.id,
      if (p.parentId == null)
        for (final e in events)
          if (e.id != id && e.listId == p.listId) e.id,
    ];
    for (final s in siblings) {
      keyOf(s);
    }
    order.remove(id);
    final after = p.afterId;
    if (after != null) {
      order.insert(order.indexOf(after) + 1, id);
    } else if (siblings.isEmpty) {
      order.add(id);
    } else {
      final first = siblings.map(order.indexOf).reduce((a, b) => a < b ? a : b);
      order.insert(first, id);
    }
  }

  CommandResult _ok(String id) => CommandOk(id, Version.initial, const []);

  @override
  Future<CommandResult> createList(String title, {int? colorIndex}) async {
    calls.add('list.create:$title');
    final f = _failure();
    if (f != null) return f;
    final id = 'list${_n++}';
    lists.add(TaskListView(id: id, title: title, colorIndex: colorIndex, orderKey: ''));
    _changed();
    return _ok(id);
  }

  void _setList(String id, TaskListView Function(TaskListView) f) {
    final i = lists.indexWhere((l) => l.id == id);
    lists[i] = f(lists[i]);
    _changed();
  }

  @override
  Future<CommandResult> renameList(String listId, String title) async {
    calls.add('list.rename:$listId:$title');
    final f = _failure();
    if (f != null) return f;
    _setList(listId, (l) => TaskListView(id: l.id, title: title, colorIndex: l.colorIndex, orderKey: ''));
    return _ok(listId);
  }

  @override
  Future<CommandResult> setListColor(String listId, int? colorIndex) async {
    calls.add('list.color:$listId:$colorIndex');
    final f = _failure();
    if (f != null) return f;
    _setList(listId, (l) => TaskListView(id: l.id, title: l.title, colorIndex: colorIndex, orderKey: ''));
    return _ok(listId);
  }

  @override
  Future<CommandResult> moveList(String listId, {String? afterId}) async {
    calls.add('list.move:$listId@$afterId');
    final f = _failure();
    if (f != null) return f;
    final l = lists.firstWhere((x) => x.id == listId);
    lists.remove(l);
    lists.insert(afterId == null ? 0 : lists.indexWhere((x) => x.id == afterId) + 1, l);
    _changed();
    return _ok(listId);
  }

  @override
  Future<CommandResult> trashList(String listId) async {
    calls.add('list.trash:$listId');
    final f = _failure();
    if (f != null) return f;
    final l = lists.firstWhere((x) => x.id == listId);
    final mine = world._mine();
    final gone = <String>{
      for (final t in mine)
        if (t.listId == listId && t.parentId == null) t.id
    };
    var grew = true;
    while (grew) {
      final before = gone.length;
      gone.addAll([
        for (final t in mine)
          if (gone.contains(t.parentId)) t.id
      ]);
      grew = gone.length != before;
    }
    final tasks = [
      for (final t in mine)
        if (gone.contains(t.id)) t
    ];
    final evs = [
      for (final e in events)
        if (e.listId == listId) e
    ];
    mine.removeWhere((t) => gone.contains(t.id));
    events.removeWhere(evs.contains);
    lists.remove(l);
    _trashed[listId] = (l, tasks, evs);
    _changed();
    return _ok(listId);
  }

  @override
  Future<CommandResult> restoreList(String listId) async {
    calls.add('list.restore:$listId');
    final f = _failure();
    if (f != null) return f;
    final t = _trashed.remove(listId);
    if (t == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'not found');
    lists.add(t.$1);
    world._mine().addAll(t.$2);
    events.addAll(t.$3);
    _changed();
    return _ok(listId);
  }

  @override
  Future<CommandResult> moveTask(String taskId, ItemPlace place) async {
    calls.add('task.move:$taskId:${describe(place)}');
    final f = _failure();
    if (f != null) return f;
    _place(taskId, place);
    world._replace(taskId, (t) => world._copy(t, setPlace: true, parentId: place.parentId, listId: place.listId));
    _changed();
    return _ok(taskId);
  }

  @override
  Future<CommandResult> moveEvent(String eventId, ItemPlace place) async {
    calls.add('event.move:$eventId:${describe(place)}');
    final f = _failure();
    if (f != null) return f;
    _place(eventId, place);
    final i = events.indexWhere((e) => e.id == eventId);
    final e = events[i];
    events[i] = OverviewEventView(
        id: e.id, title: e.title, listId: place.listId, colorIndex: e.colorIndex, orderKey: '', schedule: e.schedule);
    _changed();
    return _ok(eventId);
  }

  @override
  Future<CommandResult> setTaskColor(String taskId, int? colorIndex) async {
    calls.add('task.color:$taskId:$colorIndex');
    final f = _failure();
    if (f != null) return f;
    world._replace(taskId, (t) => world._copy(t, setColor: true, colorIndex: colorIndex));
    return _ok(taskId);
  }

  @override
  Future<CommandResult> setEventColor(String eventId, int? colorIndex) async {
    calls.add('event.color:$eventId:$colorIndex');
    final f = _failure();
    if (f != null) return f;
    final i = events.indexWhere((e) => e.id == eventId);
    final e = events[i];
    events[i] = OverviewEventView(
        id: e.id, title: e.title, listId: e.listId, colorIndex: colorIndex, orderKey: '', schedule: e.schedule);
    _changed();
    return _ok(eventId);
  }

  void dispose() => _changes.close();
}

/// Taps "Add task": in the Overview it is in the + menu (P03 UX U3).
Future<void> tapAddTask(WidgetTester tester) async {
  final menu = find.byKey(const Key('add-menu'));
  if (menu.evaluate().isNotEmpty) {
    await tester.tap(menu);
    await tester.pumpAndSettle();
  }
  await tester.tap(find.byTooltip('New task').last);
}
/// Dogfooding C1: a new event (or all-day event) from a time slot of the
/// Calendar's day grid (there is no + button). Switches to the day view if
/// needed; [minute] is after the folded night (00:00–06:00, 48 px an hour).
Future<void> newEventFromSlot(WidgetTester tester, {int minute = 9 * 60}) async {
  final day = find.byKey(const ValueKey('calendar-mode-day'));
  if (find.byKey(const Key('calendar-grid')).evaluate().isEmpty || day.evaluate().isNotEmpty) {
    await tester.tap(day);
    await tester.pumpAndSettle();
  }
  await tester.drag(find.byKey(const Key('calendar-grid')), const Offset(0, 3000)); // to 00:00
  await tester.pumpAndSettle();
  final grid = find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key as ValueKey<String>).value.startsWith('grid-'));
  await tester.tapAt(tester.getTopLeft(grid.first) + Offset(30, 28 + (minute - 360) * 48 / 60 + 4));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('slot-event')));
  await tester.pumpAndSettle();
}
