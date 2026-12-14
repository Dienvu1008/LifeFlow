// P01 T6a: infrastructure implementations of the ports the UI consumes
// (application/app_services.dart) plus the production authorization policy.
// Every write goes through the DriftCommandGateway (ADR-0011).
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import 'package:time_kernel/time_kernel.dart' as tk;

import 'app_database.dart';
import 'sync/sync_apply_handler.dart' show syncApplyAction;
import 'profile_directory.dart';
import 'profile_store.dart';
import 'schedule_inputs.dart';
import 'schedule_mapping.dart';
import 'storage_security.dart';
import 'task_command_handler.dart';

/// MVP authorization policy (authorization-model.md): the owner of a workspace
/// may act on it; everyone else is denied (LF-INV-GOV-002, GS-11). Reads the
/// workspace owner from the store so it cannot be spoofed by the caller.
class WorkspaceOwnerAuthorization implements AuthorizationService {
  WorkspaceOwnerAuthorization(this.db);
  final AppDatabase db;

  @override
  Future<String?> denyReason(
      ActorRef actor, String action, ResourceRef ref) async {
    // P04 T3 (ADR-0056): sync only carries changes the owner already made on
    // another device. It may apply them, and nothing else, and only to a
    // workspace this device syncs, under this device's id.
    if (actor.kind == ActorKind.sync) {
      if (action != syncApplyAction) return 'sync may only apply pulled changes';
      final state = await (db.select(db.syncState)..where((s) => s.workspaceId.equals(ref.workspaceId)))
          .getSingleOrNull();
      if (state == null) return 'this workspace is not synced on this device';
      if (state.deviceId != actor.id) return 'not this device';
      return null;
    }
    // P04b T8 (ADR-0060, p04b-plan.md §4): the local person in a shared space
    // acts by their role there, as the server cached it (SHARE-002/003).
    if (actor.kind == ActorKind.member) {
      final ws = await (db.select(db.workspaces)..where((w) => w.id.equals(ref.workspaceId))).getSingleOrNull();
      if (ws == null || ws.kind != 'shared') return 'not a shared space';
      final m = await (db.select(db.spaceMembers)
            ..where((x) => x.workspaceId.equals(ref.workspaceId) & x.accountId.equals(actor.id)))
          .getSingleOrNull();
      if (m == null || m.status != 'active') return 'not a member of this space';
      if (m.role != 'owner' && m.role != 'editor') return 'a viewer cannot change the space';
      return null;
    }
    if (actor.kind != ActorKind.owner) {
      return 'only the workspace owner may act in the MVP';
    }
    final ws = await (db.select(db.workspaces)
          ..where((w) => w.id.equals(ref.workspaceId)))
        .getSingleOrNull();
    if (ws == null) return 'unknown workspace';
    if (ws.ownerId != actor.id) return 'not the owner of this workspace';
    return null;
  }
}

/// Device settings in the encrypted registry (not profile data).
class DirectorySettingsService implements SettingsService {
  DirectorySettingsService(this.directory);
  final ProfileDirectory directory;
  static const _subtaskTrash = 'subtaskTrashPolicy';

  @override
  Future<SubtaskTrashPolicy> subtaskTrashPolicy() async {
    final v = await directory.readSetting(_subtaskTrash);
    return SubtaskTrashPolicy.values
            .where((p) => p.name == v)
            .firstOrNull ??
        SubtaskTrashPolicy.ask;
  }

  @override
  Future<void> setSubtaskTrashPolicy(SubtaskTrashPolicy policy) =>
      directory.writeSetting(_subtaskTrash, policy.name);

  static const _theme = 'ui.theme';

  @override
  Future<ThemePreference> themePreference() async {
    final v = await directory.readSetting(_theme);
    return ThemePreference.values.where((p) => p.name == v).firstOrNull ?? ThemePreference.system;
  }

  @override
  Future<void> setThemePreference(ThemePreference preference) => directory.writeSetting(_theme, preference.name);

  static const _syncWhen = 'sync.when';

  @override
  Future<SyncWhen> syncWhen() async {
    final v = await directory.readSetting(_syncWhen);
    return SyncWhen.values.where((w) => w.name == v).firstOrNull ?? SyncWhen.automatic;
  }

  @override
  Future<void> setSyncWhen(SyncWhen when) => directory.writeSetting(_syncWhen, when.name);

  // P05b D9 (ADR-0076): by the file's content hash, so the same PDF opens at
  // its page wherever it is attached. In the encrypted registry like the rest.
  static String _pdfPage(String hash) => 'pdf.page.$hash';

  @override
  Future<int?> lastPdfPage(String hash) async {
    final v = int.tryParse(await directory.readSetting(_pdfPage(hash)) ?? '');
    return v != null && v >= 1 ? v : null;
  }

  // UX21 (ADR-0137): which toggles of a document are closed here.
  static String _closedToggles(String documentId) => 'ui.documents.closed.$documentId';

  @override
  Future<Set<String>> closedToggles(String documentId) async {
    final v = await directory.readSetting(_closedToggles(documentId));
    if (v == null || v.isEmpty) return {};
    try {
      return {for (final id in jsonDecode(v) as List) id as String};
    } on Object {
      return {}; // an unreadable setting only opens the toggles
    }
  }

  @override
  Future<void> setClosedToggles(String documentId, Set<String> blockIds) =>
      directory.writeSetting(_closedToggles(documentId), blockIds.isEmpty ? '' : jsonEncode(blockIds.toList()..sort()));

  @override
  Future<void> setLastPdfPage(String hash, int page) async {
    if (page < 1) return;
    await directory.writeSetting(_pdfPage(hash), '$page');
  }

  // P05b D7 (ADR-0078): reading aloud, this device's.
  static const _speed = 'tts.speed';
  static String _voice(String language) => 'tts.voice.$language';

  @override
  Future<double> readingSpeed() async {
    final v = double.tryParse(await directory.readSetting(_speed) ?? '');
    if (v == null || v.isNaN) return 1.0;
    return v.clamp(minReadingSpeed, maxReadingSpeed);
  }

  @override
  Future<void> setReadingSpeed(double speed) =>
      directory.writeSetting(_speed, '${speed.isNaN ? 1.0 : speed.clamp(minReadingSpeed, maxReadingSpeed)}');

  @override
  Future<String?> readingVoice(String language) async {
    final v = await directory.readSetting(_voice(language));
    return v == null || v.isEmpty ? null : v;
  }

  @override
  Future<void> setReadingVoice(String language, String name) => directory.writeSetting(_voice(language), name);

  // P06b W6 (ADR-0094): this device's.
  static const _retention = 'trash.retentionDays';
  static const _showArchived = 'archive.showScheduled';

  /// Kept in step with the stored setting (read by the agenda queries).
  bool showArchivedCache = false;

  @override
  Future<int> trashRetentionDays() async {
    final v = int.tryParse(await directory.readSetting(_retention) ?? '');
    return v != null && trashRetentionChoices.contains(v) ? v : defaultTrashRetentionDays;
  }

  @override
  Future<void> setTrashRetentionDays(int days) =>
      directory.writeSetting(_retention, '${trashRetentionChoices.contains(days) ? days : defaultTrashRetentionDays}');

  @override
  Future<bool> showArchivedScheduled() async {
    final v = await directory.readSetting(_showArchived) == 'true';
    showArchivedCache = v;
    return v;
  }

  @override
  Future<void> setShowArchivedScheduled(bool show) async {
    showArchivedCache = show;
    await directory.writeSetting(_showArchived, '$show');
  }

  static const _documentsLayout = 'ui.documents.layout';

  @override
  Future<DocumentsLayout> documentsLayout() async {
    final v = await directory.readSetting(_documentsLayout);
    return DocumentsLayout.values.where((l) => l.name == v).firstOrNull ?? DocumentsLayout.list;
  }

  @override
  Future<void> setDocumentsLayout(DocumentsLayout layout) => directory.writeSetting(_documentsLayout, layout.name);

  // UX18 (ADR-0134).
  static const _timelineLayout = 'ui.timeline.layout';
  static const _timelineSkipEmpty = 'ui.timeline.skipEmptyDays';

  @override
  Future<TimelineLayout> timelineLayout() async {
    final v = await directory.readSetting(_timelineLayout);
    return TimelineLayout.values.where((l) => l.name == v).firstOrNull ?? TimelineLayout.list;
  }

  @override
  Future<void> setTimelineLayout(TimelineLayout layout) => directory.writeSetting(_timelineLayout, layout.name);

  @override
  Future<bool> timelineSkipsEmptyDays() async => await directory.readSetting(_timelineSkipEmpty) == 'true';

  @override
  Future<void> setTimelineSkipsEmptyDays(bool skip) => directory.writeSetting(_timelineSkipEmpty, '$skip');

  // UX20 (ADR-0136).
  static const _linkPreview = 'ui.documents.linkPreview';

  @override
  Future<LinkPreviewStyle> linkPreviewStyle() async {
    final v = await directory.readSetting(_linkPreview);
    return LinkPreviewStyle.values.where((s) => s.name == v).firstOrNull ?? LinkPreviewStyle.sheet;
  }

  @override
  Future<void> setLinkPreviewStyle(LinkPreviewStyle style) => directory.writeSetting(_linkPreview, style.name);

  // UX26 (ADR-0142): JSON {"order": [keys], "hidden": [keys]}; anything
  // unreadable is the app's own arrangement.
  static const _navLayout = 'ui.nav.layout';
  static const _maxNavKeys = 32;

  @override
  Future<NavLayout> navLayout() async {
    final raw = await directory.readSetting(_navLayout);
    if (raw == null || raw.isEmpty) return const NavLayout();
    try {
      final v = jsonDecode(raw);
      if (v is! Map) return const NavLayout();
      List<String> keys(Object? x) => x is List
          ? [for (final k in x.take(_maxNavKeys)) if (k is String && k.isNotEmpty && k.length <= 32) k]
          : const [];
      final order = <String>[];
      for (final k in keys(v['order'])) {
        if (!order.contains(k)) order.add(k);
      }
      return NavLayout(order: order, hidden: keys(v['hidden']).toSet());
    } on FormatException {
      return const NavLayout();
    }
  }

  @override
  Future<void> setNavLayout(NavLayout layout) => directory.writeSetting(
      _navLayout, layout.isDefault ? '' : jsonEncode({'order': layout.order, 'hidden': [...layout.hidden]..sort()}));

  static const _language = 'ui.language';
  static const languageCodes = {'en', 'fr', 'de', 'zh', 'ja', 'ko', 'vi', 'th', 'es', 'pt', 'nb', 'sv', 'fi', 'ru'};
  @override
  Future<String?> appLanguage() async {
    final v = await directory.readSetting(_language);
    return languageCodes.contains(v) ? v : null;
  }

  @override
  Future<void> setAppLanguage(String? code) {
    if (code != null && !languageCodes.contains(code)) throw ArgumentError.value(code, 'code', 'unknown language');
    return directory.writeSetting(_language, code ?? 'system');
  }

  static const _collapsed = 'ui.overview.collapsed';

  @override
  Future<Set<String>> collapsedItems() async {
    final v = await directory.readSetting(_collapsed);
    if (v == null) return {};
    try {
      return {for (final id in jsonDecode(v) as List) id as String};
    } on Object {
      return {}; // an unreadable setting only loses the expand state
    }
  }

  @override
  Future<void> setCollapsedItems(Set<String> ids) =>
      directory.writeSetting(_collapsed, jsonEncode((ids.toList()..sort())));

  /// WS3 (ADR-0125): one layout per profile ('' once forgotten).
  static String _layoutKey(String profileId) => 'ui.workspace.layout.$profileId';

  @override
  Future<String?> workspaceLayout(String profileId) async {
    final v = await directory.readSetting(_layoutKey(profileId));
    return v == null || v.isEmpty ? null : v;
  }

  @override
  Future<void> setWorkspaceLayout(String profileId, String? layout) =>
      directory.writeSetting(_layoutKey(profileId), layout ?? '');

  static const _handles = 'ui.dragHandles';
  static const _font = 'ui.font';
  static const _textScale = 'ui.textScale';

  @override
  Future<AppearanceSettings> appearance() async {
    final h = await directory.readSetting(_handles);
    final f = await directory.readSetting(_font);
    final s = double.tryParse(await directory.readSetting(_textScale) ?? '');
    final c = await directory.readSetting(_completeButton);
    final w = await directory.readSetting(_workspace);
    final cs = await directory.readSetting(_cardStyle);
    Future<int?> colour(String key) async => int.tryParse(await directory.readSetting(key) ?? '');
    final days = DayColours(
      saturday: await colour(_saturday),
      sunday: await colour(_sunday),
      dayHeader: await colour(_dayHeader),
    );
    return const AppearanceSettings().copyWith(
      dragHandles: DragHandles.values.where((v) => v.name == h).firstOrNull,
      font: AppFont.values.where((v) => v.name == f).firstOrNull,
      textScale: s,
      completeButton: c == null ? null : c != 'false',
      workspace: w == null ? null : w != 'false',
      cardStyle: CardStyle.values.where((v) => v.name == cs).firstOrNull,
      dayColours: days,
    );
  }

  /// UX4 (ADR-0115): the complete box on Timeline and Calendar items.
  static const _completeButton = 'ui.items.completeButton';

  /// WS1 (ADR-0123): the workspace on wide windows.
  static const _workspace = 'ui.workspace';

  /// UX13 (ADR-0129): the items' card style.
  static const _cardStyle = 'ui.cardStyle';

  /// UX14 (ADR-0130): the days' colours ('' = none).
  static const _saturday = 'ui.colour.saturday';
  static const _sunday = 'ui.colour.sunday';
  static const _dayHeader = 'ui.colour.dayHeader';

  @override
  Future<void> setAppearance(AppearanceSettings settings) async {
    final s = settings.copyWith(); // clamped
    await directory.writeSetting(_handles, s.dragHandles.name);
    await directory.writeSetting(_font, s.font.name);
    await directory.writeSetting(_textScale, '${s.textScale}');
    await directory.writeSetting(_completeButton, '${s.completeButton}');
    await directory.writeSetting(_workspace, '${s.workspace}');
    await directory.writeSetting(_cardStyle, s.cardStyle.name);
    final d = s.dayColours;
    await directory.writeSetting(_saturday, '${d.saturday ?? ''}');
    await directory.writeSetting(_sunday, '${d.sunday ?? ''}');
    await directory.writeSetting(_dayHeader, '${d.dayHeader ?? ''}');
  }

  static const _maxOcc = 'planning.maxOccurrences';
  static const _maxDays = 'planning.maxWindowDays';
  static const _monthEnd = 'planning.defaultMonthEnd';
  static const _weekStart = 'planning.firstDayOfWeek';
  static const _hiddenFrom = 'planning.hiddenFrom';
  static const _hiddenTo = 'planning.hiddenTo';

  /// Kept in step with the stored settings (read by the agenda queries).
  final limitsCache = PlanningLimitsCache();

  @override
  Future<PlanningSettings> planningSettings() async {
    final occ = int.tryParse(await directory.readSetting(_maxOcc) ?? '');
    final days = int.tryParse(await directory.readSetting(_maxDays) ?? '');
    final monthEnd = await directory.readSetting(_monthEnd);
    final week = int.tryParse(await directory.readSetting(_weekStart) ?? '');
    final hiddenFrom = int.tryParse(await directory.readSetting(_hiddenFrom) ?? '');
    final hiddenTo = int.tryParse(await directory.readSetting(_hiddenTo) ?? '');
    final s = PlanningSettings(
      maxOccurrences: occ ?? PlanningSettings.defaultMaxOccurrences,
      maxWindowDays: days ?? PlanningSettings.defaultMaxWindowDays,
      defaultMonthEnd:
          MonthEndChoice.values.where((m) => m.name == monthEnd).firstOrNull ?? MonthEndChoice.skip,
      firstDayOfWeek: week == 7 ? Weekday.sunday : Weekday.monday,
      hiddenFrom: hiddenFrom ?? PlanningSettings.defaultHiddenFrom,
      hiddenTo: hiddenTo ?? PlanningSettings.defaultHiddenTo,
    ).clamped();
    limitsCache.value = s;
    return s;
  }

  @override
  Future<void> setPlanningSettings(PlanningSettings settings) async {
    final s = settings.clamped();
    await directory.writeSetting(_maxOcc, '${s.maxOccurrences}');
    await directory.writeSetting(_maxDays, '${s.maxWindowDays}');
    await directory.writeSetting(_monthEnd, s.defaultMonthEnd.name);
    await directory.writeSetting(_weekStart, '${s.firstDayOfWeek.isoNumber}');
    await directory.writeSetting(_hiddenFrom, '${s.hiddenFrom}');
    await directory.writeSetting(_hiddenTo, '${s.hiddenTo}');
    limitsCache.value = s;
  }
}

/// Maps the startup self-check to the UI-facing notice (ADR-0021).
StorageNotice storageNoticeFrom(AtRestStatus s) => StorageNotice(
      atRestEncrypted: s.encrypted,
      trackedException: s.isTrackedException,
      message: s.warning,
    );

/// Read side: tasks of the ACTIVE profile's workspace, trash excluded.
class DriftTaskQueries implements TaskQueries {
  DriftTaskQueries(this.db) : _store = ProfileStore(db);
  final AppDatabase db;
  final ProfileStore _store;

  @override
  Stream<List<TaskView>> watchTasks() async* {
    final profile = await _store.getActiveProfile();
    if (profile == null) {
      yield const [];
      return;
    }
    final ws = profile.activeWorkspaceId.value;
    final query = db.select(db.tasks).join([
      leftOuterJoin(
          db.schedules,
          db.schedules.subjectType.equals('task') &
              db.schedules.subjectId.equalsExp(db.tasks.id) &
              db.schedules.deletedAt.isNull()),
      // P03 UX U2: only a live list counts (a merge can leave a task in a
      // trashed list; it shows in no list then).
      leftOuterJoin(db.taskLists,
          db.taskLists.id.equalsExp(db.tasks.taskListId) & db.taskLists.deletedAt.isNull() & db.taskLists.archivedAt.isNull()),
    ])
      ..where(db.tasks.workspaceId.equals(ws) & db.tasks.deletedAt.isNull() & db.tasks.archivedAt.isNull())
      // P03 UX U2: order keys within each container (new items are keyed
      // at the end, so this keeps the creation order); id breaks a tie.
      ..orderBy([OrderingTerm.asc(db.tasks.orderKey), OrderingTerm.asc(db.tasks.id)]);
    yield* query.watch().map((rows) => [
          for (final row in rows)
            () {
              final r = row.readTable(db.tasks);
              final s = row.readTableOrNull(db.schedules);
              TaskScheduleInput? schedule;
              if (s != null) {
                try {
                  final (spec, rule) = readSchedule(s);
                  schedule = scheduleInputOf(spec, rule);
                } on BadScheduleRow {
                  schedule = null; // never shown half-read
                }
              }
              return TaskView(
                id: r.id,
                title: r.title,
                status: r.status,
                parentId: r.parentTaskId,
                createdAt: r.createdAt,
                schedule: schedule,
                listId: r.parentTaskId == null ? row.readTableOrNull(db.taskLists)?.id : null,
                colorIndex: r.colorIndex,
                orderKey: r.orderKey,
                notes: r.notes,
                assigneeId: r.assigneeId,
                changedBy: r.changedBy,
                updatedAt: r.updatedAt,
                // UX5: read leniently (a damaged value is none).
                place: PlaceInput.decode(r.place),
                links: LinkInput.decodeAll(r.links),
              checklist: decodeChecklist(r.checklist),
              files: decodeItemFiles(r.files),
              lockSubtasks: r.lockSubtasks,
              );
            }(),
        ]);
  }
}

/// The zones of the Time Kernel's database (P02 T6a).
class KernelZoneCatalog implements ZoneCatalog {
  const KernelZoneCatalog();
  @override
  List<String> zoneNames() => tk.TimeZones.names();
  @override
  bool isKnown(String zone) => tk.TimeZones.isKnown(zone);

  /// The zone the platform reports, if this build knows it; otherwise UTC
  /// (never a guess that silently shifts timed items).
  String deviceZoneOr(String? reported) =>
      reported != null && isKnown(reported) ? reported : 'UTC';

  @override
  SchedulePointInput inZone(SchedulePointInput p, String zone) {
    if (!p.isTimed || p.zone == zone || !isKnown(zone) || !isKnown(p.zone!)) return p;
    return devicePointOf(pointOf(p), zone) ?? p;
  }
}

/// Query limits for the agenda and calendar, from the device settings
/// (owner decision D1). Read once, updated when the settings change.
class PlanningLimitsCache {
  PlanningSettings value = const PlanningSettings();
  tk.OccurrenceLimits get limits =>
      tk.OccurrenceLimits(maxOccurrences: value.maxOccurrences, maxWindowDays: value.maxWindowDays);
}

/// Write side for tasks via the gateway, acting as the active profile's owner.
class DriftTaskService implements TaskService {
  DriftTaskService(this.db, this.gateway) : _store = ProfileStore(db);
  final AppDatabase db;
  final CommandGateway gateway;
  final ProfileStore _store;
  final _handler = TaskCommandHandler();
  final _uuid = const Uuid();

  Future<CommandResult> _run(
    String type,
    Map<String, Object?> payload, {
    Version? expected,
  }) async {
    final profile = await _store.getActiveProfile();
    if (profile == null) {
      return const CommandFailure(CommandFailureKind.notFound,
          reason: 'no active profile');
    }
    // P04b T8 (ADR-0060): the workspace and the actor of this command.
    final ctx = (await _store.commandContext())!;
    return gateway.execute(
      Command(
        operationId: _uuid.v7(),
        actor: ctx.actor,
        workspaceId: ctx.workspaceId,
        type: type,
        payload: payload,
        expectedVersion: expected,
        issuedAt: Instant.now(),
      ),
      _handler,
    );
  }

  Future<Version?> _versionOf(String id) async {
    final row = await (db.select(db.tasks)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : Version(row.version);
  }

  Future<CommandResult> _update(
      String type, String id, Map<String, Object?> extra) async {
    final v = await _versionOf(id);
    if (v == null) {
      return const CommandFailure(CommandFailureKind.notFound,
          reason: 'task not found');
    }
    return _run(type, {'id': id, ...extra}, expected: v);
  }

  @override
  Future<CommandResult> create(String title, {String? parentId, String? listId}) {
    final t = title.trim();
    if (t.isEmpty) {
      return Future.value(const CommandFailure(
          CommandFailureKind.validationFailed,
          reason: 'title is empty'));
    }
    return _run('CreateTask', {
      'op': 'create',
      'id': EntityId.generate().value,
      'title': t,
      'parentId': parentId,
      if (listId != null) 'listId': listId,
    });
  }

  @override
  Future<CommandResult> rename(String id, String title) {
    final t = title.trim();
    if (t.isEmpty) {
      return Future.value(const CommandFailure(
          CommandFailureKind.validationFailed,
          reason: 'title is empty'));
    }
    return _update('RenameTask', id, {'op': 'rename', 'title': t});
  }

  @override
  Future<CommandResult> setNotes(String id, String? notes) =>
      _update('SetTaskNotes', id, {'op': 'setNotes', 'notes': notes});

  @override
  Future<CommandResult> setPlace(String id, PlaceInput? place) {
    final p = place?.normalized();
    final problem = p?.problem;
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _update('SetTaskPlace', id, {'op': 'setPlace', 'place': p?.toJson()});
  }

  @override
  Future<CommandResult> setLinks(String id, List<LinkInput> links) {
    final problem = LinkInput.problemOf(links);
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _update('SetTaskLinks', id, {'op': 'setLinks', 'links': links.isEmpty ? null : [for (final l in links) l.toJson()]});
  }

  @override
  Future<CommandResult> setLockSubtasks(String id, {required bool locked}) =>
      _update(locked ? 'LockSubtasks' : 'UnlockSubtasks', id, {'op': 'setLockSubtasks', 'locked': locked});

  @override
  Future<CommandResult> setFiles(String id, List<AttachmentRef> files) {
    final problem = itemFilesProblem(files);
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _update('SetTaskFiles', id, {'op': 'setFiles', 'files': files.isEmpty ? null : [for (final f in files) f.toJson()]});
  }

  @override
  Future<CommandResult> setChecklist(String id, List<ChecklistItem> items) {
    final list = normalizeChecklist(items);
    final problem = checklistProblem(list);
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _update('SetTaskChecklist', id, {'op': 'setChecklist', 'checklist': list.isEmpty ? null : [for (final i in list) i.toJson()]});
  }

  @override
  Future<CommandResult> complete(String id, {required bool withDescendants}) =>
      _update(
        withDescendants ? 'CompleteTaskWithDescendants' : 'CompleteTaskOnly',
        id,
        {'op': 'complete', 'cascade': withDescendants ? 'all' : 'parentOnly'},
      );

  @override
  Future<CommandResult> reopen(String id) =>
      _update('ReopenTask', id, {'op': 'reopen'});

  @override
  Future<CommandResult> trash(String id, {bool withSubtasks = false}) => _update(
        withSubtasks ? 'TrashTaskWithSubtasks' : 'TrashTask',
        id,
        {'op': 'trash', 'cascade': withSubtasks ? 'all' : 'parentOnly'},
      );
}
