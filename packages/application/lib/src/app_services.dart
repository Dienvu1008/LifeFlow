// P01 T6a: the surface the UI is allowed to see (ADR-0019, FF-ARCH-04).
// `ui` depends on these read models and service ports only — never on
// infrastructure, Drift or domain internals. Implementations live in
// infrastructure and are wired in the app composition root.
import 'dart:typed_data';

import 'package:domain/domain.dart' show AttachmentRef;

import 'package:foundation/foundation.dart';

import 'checklists.dart';
import 'command.dart';
import 'places.dart';
import 'planning.dart';
import 'sync.dart' show SyncWhen;

/// Read model of a task for list display. Plain data, no behavior.
class TaskView {
  const TaskView({
    required this.id,
    required this.title,
    required this.status,
    required this.parentId,
    required this.createdAt,
    this.schedule,
    this.listId,
    this.colorIndex,
    this.orderKey = 'a0',
    this.notes,
    this.assigneeId,
    this.changedBy,
    this.updatedAt,
    this.place,
    this.links = const [],
    this.checklist = const [],
    this.files = const [],
    this.lockSubtasks = false,
  });

  /// P04b T13 (B9, B10): in a shared space, the member it is assigned to
  /// and who changed it last (account ids), and when.
  final String? assigneeId;
  final String? changedBy;
  final DateTime? updatedAt;

  final String id;
  final String title;

  /// inbox | todo | inProgress | done | cancelled
  final String status;
  final String? parentId;
  final DateTime createdAt;

  /// The task's schedule, if it has one (P02 T6a).
  final TaskScheduleInput? schedule;

  /// P03 UX U2: the live list of a top-level task (null: in no list, and
  /// always null for a subtask, which follows its top-level task).
  final String? listId;

  /// 0..11 in the item palette, or null.
  final int? colorIndex;

  /// Order among the items of its container (then by id).
  final String orderKey;

  /// Dogfooding F3: free notes (null = none).
  final String? notes;

  /// UX5 (ADR-0116): where it happens (null = nowhere given) and its links.
  final PlaceInput? place;
  final List<LinkInput> links;

  /// UX6 (ADR-0117): its checklist. A one-off task is ticked here; a repeating
  /// task's times are ticked one by one (TaskChecklists).
  final List<ChecklistItem> checklist;

  /// UX7 (ADR-0118): its files and pictures (references; each file is on the
  /// device that added it).
  final List<AttachmentRef> files;

  /// UX9 (ADR-0120): its subtasks keep their place in the Overview (no drag,
  /// no move entries, nothing dropped among them).
  final bool lockSubtasks;

  bool get isDone => status == 'done';
}

/// Read side for tasks, scoped to the ACTIVE profile's workspace
/// (LF-INV-ID-002). Excludes trashed tasks (LF-INV-TASK-011).
abstract interface class TaskQueries {
  /// Emits the current list, then again after every change. Re-subscribe after
  /// a profile switch so the stream follows the new active workspace.
  Stream<List<TaskView>> watchTasks();
}

/// Write side for tasks. Every call goes through the command gateway
/// (ADR-0011): authorize, version-check, atomic set. Failures are returned,
/// never thrown, so the UI can show a message.
abstract interface class TaskService {
  /// [listId] places a top-level task in a list (ignored for a subtask). A
  /// new task goes to the end of its place.
  Future<CommandResult> create(String title, {String? parentId, String? listId});
  Future<CommandResult> rename(String id, String title);

  /// Dogfooding F3: the task's notes; empty or null removes them.
  Future<CommandResult> setNotes(String id, String? notes);

  /// UX5 (ADR-0116): where it happens; null or empty removes it.
  Future<CommandResult> setPlace(String id, PlaceInput? place);

  /// UX5 (ADR-0116): its web links (http or https, at most [maxLinks]).
  Future<CommandResult> setLinks(String id, List<LinkInput> links);

  /// UX6 (ADR-0117): its checklist (at most [maxChecklistItems] lines).
  Future<CommandResult> setChecklist(String id, List<ChecklistItem> items);

  /// UX7 (ADR-0118): its files (at most [maxItemFiles]), kept with
  /// AttachmentService.add first.
  Future<CommandResult> setFiles(String id, List<AttachmentRef> files);

  /// UX9 (ADR-0120): locks (or unlocks) the place of its subtasks.
  Future<CommandResult> setLockSubtasks(String id, {required bool locked});

  /// [withDescendants] true = CompleteTaskWithDescendants, false =
  /// CompleteTaskOnly (open subtasks are recorded in the audit, OQ-R3).
  Future<CommandResult> complete(String id, {required bool withDescendants});

  /// Undoes a completion: a done (or cancelled) task becomes open again
  /// (`todo`). Its subtasks are not changed.
  Future<CommandResult> reopen(String id);

  /// [withSubtasks] true = the task and all its subtasks go to the trash;
  /// false = only the task, and its direct subtasks move up one level.
  Future<CommandResult> trash(String id, {bool withSubtasks = false});
}

/// The app's brightness (device setting, P03 UX U1).
enum ThemePreference { system, light, dark }

/// P06g: the Documents destination as a list (the tree, with folding and
/// dragging) or as a grid of cards.
enum DocumentsLayout { list, grid }

/// UX18 (ADR-0134): the Timeline as a list of days or as a time grid
/// (days side by side, the hours down).
enum TimelineLayout { list, grid }

/// UX20 (ADR-0136): where a linked document's preview shows: a sheet from
/// the bottom (as before) or a popup in the middle.
enum LinkPreviewStyle { sheet, popup }

/// UX26 (ADR-0142): the navigation's destinations as arranged on this
/// device: their [order] and the [hidden] ones, by their keys (overview,
/// timeline, calendar, ...). Empty: as the app has them. A key this build
/// does not know is left out; one not in [order] comes after, in the app's
/// order.
class NavLayout {
  const NavLayout({this.order = const [], this.hidden = const {}});
  final List<String> order;
  final Set<String> hidden;

  bool get isDefault => order.isEmpty && hidden.isEmpty;

  @override
  bool operator ==(Object o) =>
      o is NavLayout &&
      o.order.length == order.length &&
      [for (var i = 0; i < order.length; i++) o.order[i] == order[i]].every((x) => x) &&
      o.hidden.length == hidden.length &&
      o.hidden.containsAll(hidden);

  @override
  int get hashCode => Object.hash(Object.hashAll(order), Object.hashAllUnordered(hidden));

  @override
  String toString() => 'NavLayout($order, hidden: $hidden)';
}

/// Dogfooding O1: when the Overview shows drag handles. [auto] = with a
/// pointer (Windows, macOS, Linux), not on phones.
enum DragHandles { auto, always, never }

/// Dogfooding O3: the app's typeface; the three named fonts are bundled
/// (never downloaded, LF-INV-PRIV-001).
enum AppFont { system, inter, notoSans, beVietnamPro }

/// Dogfooding O1/O3: how the app looks on this device (not profile data).
class AppearanceSettings {
  const AppearanceSettings({
    this.dragHandles = DragHandles.auto,
    this.font = AppFont.system,
    this.textScale = 1.0,
    this.completeButton = true,
    this.workspace = true,
    this.cardStyle = CardStyle.sideBar,
    this.dayColours = const DayColours(),
  });
  final DragHandles dragHandles;
  final AppFont font;

  /// Multiplies the system's text scale; [textScaleRange].
  final double textScale;
  static const textScaleRange = (min: 0.8, max: 1.5);

  /// UX4 (ADR-0115): the "mark as completed" box on the Timeline's and the
  /// Calendar's task items. Off: the item's options menu offers it instead.
  final bool completeButton;

  /// WS1 (ADR-0123): on a wide window (840 or more), the workspace: a
  /// sidebar and tabs. Off: one screen at a time, as on a phone.
  final bool workspace;

  /// UX13 (ADR-0129): how items' cards show their colour.
  final CardStyle cardStyle;
  /// UX14 (ADR-0130): the colours of Saturday, Sunday and the Timeline's day
  /// headers.
  final DayColours dayColours;
  AppearanceSettings copyWith(
          {DragHandles? dragHandles,
          AppFont? font,
          double? textScale,
          bool? completeButton,
          bool? workspace,
          CardStyle? cardStyle,
          DayColours? dayColours}) =>
      AppearanceSettings(
        dragHandles: dragHandles ?? this.dragHandles,
        font: font ?? this.font,
        textScale: (textScale ?? this.textScale).clamp(textScaleRange.min, textScaleRange.max),
        completeButton: completeButton ?? this.completeButton,
        workspace: workspace ?? this.workspace,
        cardStyle: cardStyle ?? this.cardStyle,
        dayColours: dayColours ?? this.dayColours,
      );

  @override
  bool operator ==(Object o) =>
      o is AppearanceSettings &&
      o.dragHandles == dragHandles &&
      o.font == font &&
      o.textScale == textScale &&
      o.completeButton == completeButton &&
      o.workspace == workspace &&
      o.cardStyle == cardStyle &&
      o.dayColours == dayColours;
  @override
  int get hashCode => Object.hash(dragHandles, font, textScale, completeButton, workspace, cardStyle, dayColours);
}

/// UX14 (ADR-0130): the colour of Saturday's and Sunday's names and dates in
/// the calendars, and of the Timeline's day headers, as 0xAARRGGBB; null:
/// the theme's (no colour of their own).
class DayColours {
  const DayColours({this.saturday, this.sunday, this.dayHeader});
  final int? saturday;
  final int? sunday;
  final int? dayHeader;

  /// [weekday]'s colour (Saturday's, Sunday's; none for the other days).
  int? of(Weekday weekday) => switch (weekday) {
        Weekday.saturday => saturday,
        Weekday.sunday => sunday,
        _ => null,
      };

  @override
  bool operator ==(Object o) => o is DayColours && o.saturday == saturday && o.sunday == sunday && o.dayHeader == dayHeader;
  @override
  int get hashCode => Object.hash(saturday, sunday, dayHeader);
}

/// UX13 (ADR-0129): an item's card in the Overview and the Timeline: a bar of
/// its colour at its side on a plain card (the default), or the card filled
/// with a tone of its colour (its text in the tone that reads on it).
enum CardStyle { sideBar, filled }

/// What happens to subtasks when their parent is moved to the trash.
enum SubtaskTrashPolicy {
  /// Ask each time (default).
  ask,

  /// Trash the subtasks too.
  withSubtasks,

  /// Keep the subtasks; they move up one level.
  keepSubtasks,
}

/// Calendar settings of this device (owner decisions D1–D3).
class PlanningSettings {
  const PlanningSettings({
    this.maxOccurrences = defaultMaxOccurrences,
    this.maxWindowDays = defaultMaxWindowDays,
    this.defaultMonthEnd = MonthEndChoice.skip,
    this.firstDayOfWeek = Weekday.monday,
    this.hiddenFrom = defaultHiddenFrom,
    this.hiddenTo = defaultHiddenTo,
  });

  /// D1: at most this many occurrences per query (clamped to the bounds).
  final int maxOccurrences;

  /// D1: at most this many days per query (clamped to the bounds).
  final int maxWindowDays;

  /// D2: month-end rule for NEW repeats (each repeat stores its own).
  final MonthEndChoice defaultMonthEnd;

  /// D3: first day of the week: for the week view, and the default week
  /// start of new repeats (each repeat stores its own).
  final Weekday firstDayOfWeek;

  /// P03 UX U5 (U-D5): the night hours the day and week grids hide by
  /// default, as minutes of the day (0..1440). [hiddenFrom] > [hiddenTo]
  /// wraps past midnight (e.g. 23:00-07:00); equal hides nothing.
  final int hiddenFrom;
  final int hiddenTo;
  static const defaultHiddenFrom = 0;
  static const defaultHiddenTo = 6 * 60;

  static const defaultMaxOccurrences = 1000;
  static const defaultMaxWindowDays = 400;
  static const occurrencesRange = (min: 100, max: 5000);
  static const windowDaysRange = (min: 31, max: 1100);

  PlanningSettings copyWith({
    int? maxOccurrences,
    int? maxWindowDays,
    MonthEndChoice? defaultMonthEnd,
    Weekday? firstDayOfWeek,
    int? hiddenFrom,
    int? hiddenTo,
  }) =>
      PlanningSettings(
        maxOccurrences: maxOccurrences ?? this.maxOccurrences,
        maxWindowDays: maxWindowDays ?? this.maxWindowDays,
        defaultMonthEnd: defaultMonthEnd ?? this.defaultMonthEnd,
        firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
        hiddenFrom: hiddenFrom ?? this.hiddenFrom,
        hiddenTo: hiddenTo ?? this.hiddenTo,
      );

  /// Within the hard bounds, so a query is always bounded (LF-INV-PLAN-010).
  PlanningSettings clamped() => copyWith(
        maxOccurrences: maxOccurrences.clamp(occurrencesRange.min, occurrencesRange.max),
        maxWindowDays: maxWindowDays.clamp(windowDaysRange.min, windowDaysRange.max),
        hiddenFrom: hiddenFrom.clamp(0, 1440),
        hiddenTo: hiddenTo.clamp(0, 1440),
      );

  @override
  bool operator ==(Object o) =>
      o is PlanningSettings &&
      o.maxOccurrences == maxOccurrences &&
      o.maxWindowDays == maxWindowDays &&
      o.defaultMonthEnd == defaultMonthEnd &&
      o.firstDayOfWeek == firstDayOfWeek &&
      o.hiddenFrom == hiddenFrom &&
      o.hiddenTo == hiddenTo;
  @override
  int get hashCode => Object.hash(maxOccurrences, maxWindowDays, defaultMonthEnd, firstDayOfWeek, hiddenFrom, hiddenTo);
}

/// App settings of this device (not profile data, not synced, not exported).
abstract interface class SettingsService {
  Future<SubtaskTrashPolicy> subtaskTrashPolicy();
  Future<void> setSubtaskTrashPolicy(SubtaskTrashPolicy policy);

  /// P03 UX U1: light, dark, or as the system (default).
  Future<ThemePreference> themePreference();
  Future<void> setThemePreference(ThemePreference preference);

  /// Dogfooding O1/O3: drag handles, font and text size.
  Future<AppearanceSettings> appearance();
  Future<void> setAppearance(AppearanceSettings settings);
  Future<PlanningSettings> planningSettings();

  /// P03 UX U2/U3: the lists and tasks the user collapsed in the Overview, by id
  /// (everything else shows expanded, so a new subtask is never hidden).
  Future<Set<String>> collapsedItems();
  Future<void> setCollapsedItems(Set<String> ids);

  /// WS3 (ADR-0125): the workspace's layout on this device for the profile
  /// [profileId] (its tabs, panes and sidebar, in the UI's own text), or
  /// null when none was kept. Null forgets it.
  Future<String?> workspaceLayout(String profileId);
  Future<void> setWorkspaceLayout(String profileId, String? layout);

  /// Stores [settings] after clamping them to the bounds.
  Future<void> setPlanningSettings(PlanningSettings settings);

  /// P04 D8: when this device syncs (automatic by default).
  Future<SyncWhen> syncWhen();
  Future<void> setSyncWhen(SyncWhen when);

  /// P05b D9: the page the PDF of [hash] was last shown at on this device
  /// (1 or more), or null when it was never opened here.
  Future<int?> lastPdfPage(String hash);

  /// Remembers [page] for the PDF of [hash]; below 1 is ignored.
  Future<void> setLastPdfPage(String hash, int page);

  /// UX21 (ADR-0137): the toggles of document [documentId] closed on this
  /// device, by block id (never synced); empty when none.
  Future<Set<String>> closedToggles(String documentId);
  Future<void> setClosedToggles(String documentId, Set<String> blockIds);

  /// P05b D7: the reading-aloud speed of this device (1 by default, kept
  /// between 0.5 and 2).
  Future<double> readingSpeed();
  Future<void> setReadingSpeed(double speed);

  /// P05b D7: the voice chosen on this device for [language] (`vi`, `en`),
  /// by its name; null when none was chosen.
  Future<String?> readingVoice(String language);
  Future<void> setReadingVoice(String language, String name);

  /// P06b W6 (ADR-0094): the days the trash keeps an item before it is deleted
  /// for good ([defaultTrashRetentionDays]; 0 keeps it until the trash is emptied).
  Future<int> trashRetentionDays();
  Future<void> setTrashRetentionDays(int days);

  /// P06b W6: whether archived tasks and events that are scheduled still show on
  /// the Calendar and the Timeline (no by default).
  Future<bool> showArchivedScheduled();
  Future<void> setShowArchivedScheduled(bool show);

  /// P06g (ADR-0102): how the Documents destination shows its documents on
  /// this device (list by default).
  Future<DocumentsLayout> documentsLayout();
  Future<void> setDocumentsLayout(DocumentsLayout layout);

  /// UX18 (ADR-0134): how the Timeline shows on this device (a list by
  /// default), and whether its time grid leaves out the days without items.
  Future<TimelineLayout> timelineLayout();
  Future<void> setTimelineLayout(TimelineLayout layout);
  Future<bool> timelineSkipsEmptyDays();
  Future<void> setTimelineSkipsEmptyDays(bool skip);

  /// UX20 (ADR-0136): how a linked document is previewed on this device.
  Future<LinkPreviewStyle> linkPreviewStyle();
  Future<void> setLinkPreviewStyle(LinkPreviewStyle style);

  /// UX26 (ADR-0142): how the navigation is arranged on this device.
  Future<NavLayout> navLayout();
  Future<void> setNavLayout(NavLayout layout);

  /// P06h (ADR-0103): the app's language on this device, an ARB code such as
  /// de, or null for the device's own language.
  Future<String?> appLanguage();
  Future<void> setAppLanguage(String? code);
}

/// The IANA time zones this build knows, for a zone picker.
abstract interface class ZoneCatalog {
  /// All zone names, sorted.
  List<String> zoneNames();
  bool isKnown(String zone);

  /// UX12 (ADR-0128): [p] as the clock of [zone] shows it (a date-only point
  /// as it is). An unknown zone leaves it as it is.
  SchedulePointInput inZone(SchedulePointInput p, String zone);
}

/// Read model of a local profile for the profile chooser.
class ProfileView {
  const ProfileView({
    required this.id,
    required this.displayName,
    required this.isActive,
    required this.isBound,
    this.provider,
    this.isSignedOut = false,
    this.accountName,
    this.email,
    this.avatar,
  });

  final String id;
  final String displayName;
  final bool isActive;
  final bool isBound;

  /// AUTH3 (ADR-0113): the bound account as its provider presents it (its
  /// last sign-in): name, email and picture bytes. Null when unknown.
  final String? accountName;
  final String? email;
  final Uint8List? avatar;

  /// The name to show: the account's, else the profile's own (may be empty).
  String get shownName {
    final a = accountName?.trim() ?? '';
    return isBound && a.isNotEmpty ? a : displayName;
  }

  /// ADR-0024: bound to an account that signed out; opens only after that
  /// account signs in again.
  final bool isSignedOut;
  bool get isLocked => isBound && isSignedOut;

  /// Auth provider name when bound (an AccountProvider name: 'email',
  /// 'github', 'google', 'microsoft', 'discord', 'facebook'); never a token.
  final String? provider;
}

/// Profile chooser operations (OQ-S7: sign-out lands here, data stays).
abstract interface class ProfileService {
  Future<ProfileView?> active();
  Future<List<ProfileView>> list();
  Future<CommandResult> switchTo(String profileId);

  /// Deletes a profile that is NOT open, with all its data, from this device.
  /// Cannot be undone. The open profile is refused (switch first).
  Future<CommandResult> delete(String profileId);
}

/// A finished export, ready to be saved by the platform file dialog
/// (UC-20a, ADR-0025).
class ExportFile {
  const ExportFile({
    required this.suggestedName,
    required this.contents,
    required this.taskCount,
    this.archivePath,
    this.archiveBytes = 0,
    this.fileCount = 0,
  });

  /// e.g. `lifeflow-guest-2026-11-07.lifeflow.json`, or `….lifeflow.zip`
  /// when the export has files.
  final String suggestedName;

  /// The decrypted export text (UTF-8 JSON). Handle with care: it holds the
  /// profile's data in the clear.
  final String contents;
  final int taskCount;

  /// P05a T9 (C11, ADR-0074): when documents have files on this device, the
  /// export is a `.zip` with [contents] and the files beside it (decrypted);
  /// what is saved is then that file. Null: a plain JSON file, as before.
  ///
  /// S5-3f (ADR-0156): the `.zip` is a file on disk, in the app's own folder,
  /// written one entry at a time (it can be larger than memory). It holds the
  /// data in the clear: it is copied where the person chooses and then
  /// removed ([DataTransferService.discardExport]).
  final String? archivePath;

  /// The size of the file at [archivePath], in bytes.
  final int archiveBytes;

  /// How many files the archive holds.
  final int fileCount;
}

enum RestoreRejection {
  /// Not a LifeFlow export, truncated, or not valid JSON.
  notAnExport,

  /// Made by a newer LifeFlow (AC-20a.2): update the app first.
  newerVersion,

  /// The checksum does not match: the file was changed or damaged (SR-14).
  corrupted,

  /// Passed the checksum but the contents are inconsistent or unsafe.
  invalidContents,

  /// Too large to be a LifeFlow export.
  tooLarge,

  /// Could not write the restored data.
  storage,

  /// The file is valid but cannot be restored here as asked (for example it
  /// belongs to another profile on this device, or no choice was given).
  notApplicable,
}

/// How the records of the file and of the active profile compare
/// (tasks and task lists, matched by id). Records deleted on one side and
/// absent on the other are not counted: they are invisible to the user.
class RestoreDiff {
  const RestoreDiff({
    required this.onlyInFile,
    required this.onlyOnDevice,
    required this.differing,
    required this.newerInFile,
  });

  final int onlyInFile;
  final int onlyOnDevice;

  /// Same id on both sides, different content.
  final int differing;

  /// Of [differing]: the file's version is newer (updatedAt, then version).
  final int newerInFile;

  bool get isIdentical => onlyInFile == 0 && onlyOnDevice == 0 && differing == 0;
}

/// What restoring a file would do, computed WITHOUT writing anything.
sealed class RestorePreview {
  const RestorePreview();
}

/// The file's profile is not on this device: it is restored as a new profile
/// with its original ids.
class RestoreAsNewProfile extends RestorePreview {
  const RestoreAsNewProfile({required this.displayName, required this.taskCount});
  final String displayName;
  final int taskCount;
}

/// The file is the ACTIVE profile and nothing differs: nothing to restore.
class RestoreIdentical extends RestorePreview {
  const RestoreIdentical();
}

/// The file is the ACTIVE profile and differs; the user picks a
/// [RestoreChoice].
class RestoreDifferent extends RestorePreview {
  const RestoreDifferent(this.diff);
  final RestoreDiff diff;
}

/// The file belongs to another profile on this device. Restore it from that
/// profile (after signing in, when [locked]).
class RestoreOtherProfile extends RestorePreview {
  const RestoreOtherProfile({required this.displayName, required this.locked});
  final String displayName;
  final bool locked;
}

enum RestoreMode {
  /// The profile becomes exactly the file. Records only on this device are
  /// moved to the trash (tombstones), never hard-deleted.
  overwrite,

  /// Keep this device's data and take from the file what the options allow.
  merge,
}

/// The user's decision for a [RestoreDifferent] file.
class RestoreChoice {
  const RestoreChoice.overwrite()
      : mode = RestoreMode.overwrite,
        takeNewer = false,
        addMissing = false,
        keepDeviceParents = false;
  const RestoreChoice.merge({
    required this.takeNewer,
    required this.addMissing,
    this.keepDeviceParents = false,
  }) : mode = RestoreMode.merge;

  final RestoreMode mode;

  /// Merge (a): same id on both sides -> take the newer one.
  final bool takeNewer;

  /// Merge (b): add records that exist only in the file.
  final bool addMissing;

  /// When the merge would break the task hierarchy: keep this device's parent
  /// for those tasks (a task new from the file becomes top-level).
  final bool keepDeviceParents;

  RestoreChoice withDeviceParents() => mode == RestoreMode.overwrite
      ? this
      : RestoreChoice.merge(
          takeNewer: takeNewer, addMissing: addMissing, keepDeviceParents: true);
}

/// Result of restoring. Nothing is written unless it is [Restored] or
/// [RestoredInto].
sealed class RestoreOutcome {
  const RestoreOutcome();
}

/// The file was restored as a new profile (not activated).
class Restored extends RestoreOutcome {
  const Restored(this.profile, {required this.taskCount});
  final ProfileView profile;
  final int taskCount;
}

/// The file was restored INTO the active profile.
class RestoredInto extends RestoreOutcome {
  const RestoredInto({
    required this.added,
    required this.updated,
    required this.removed,
    required this.undoAvailable,
  });
  final int added;
  final int updated;

  /// Moved to the trash by an overwrite.
  final int removed;

  /// The state before the restore is kept and can be brought back.
  final bool undoAvailable;

  bool get changedNothing => added == 0 && updated == 0 && removed == 0;
}

/// The merge would leave tasks in a cycle, under a missing parent or list, or
/// too deep. Nothing was written. Retry with
/// [RestoreChoice.withDeviceParents], or cancel.
class RestoreHierarchyConflict extends RestoreOutcome {
  const RestoreHierarchyConflict(this.taskTitles);
  final List<String> taskTitles;
}

class RestoreRejected extends RestoreOutcome implements RestorePreview {
  const RestoreRejected(this.kind, this.message);
  final RestoreRejection kind;

  /// Safe to show to the user; never includes file contents.
  final String message;
}

/// Export / restore of one profile's data (UC-20a, FR-DATA-01/02, ADR-0025).
abstract interface class DataTransferService {
  /// Exports the ACTIVE profile: a versioned, checksummed, decrypted file with
  /// every user-owned entity, tombstones and audit (LF-INV-SEC-010). Contains
  /// no keys or tokens (LF-INV-SEC-001).
  Future<ExportFile> exportActiveProfile();

  /// Validates [text] (schema, version, checksum, consistency; SR-14) and says
  /// what a restore would do. Writes nothing.
  Future<RestorePreview> inspect(String text);

  /// P05a T9 (C11): [inspect] for a file as picked: a `.zip` export (the
  /// JSON and its files) or a plain JSON export.
  Future<RestorePreview> inspectFile(Uint8List file);

  /// P05a T9 (C11): [restore] for a file as picked. The files of a `.zip`
  /// are kept, encrypted, in the restored profile; each must match its hash.
  Future<RestoreOutcome> restoreFile(Uint8List file, {RestoreChoice? choice});

  /// S5-3f (ADR-0156): [inspectFile] for the file at [path], read from disk:
  /// the JSON, and every file of a `.zip` checked one at a time.
  Future<RestorePreview> inspectPath(String path);

  /// S5-3f: [restoreFile] for the file at [path], read from disk one file at
  /// a time (a `.zip` can be larger than memory).
  Future<RestoreOutcome> restorePath(String path, {RestoreChoice? choice});

  /// S5-3f: about how many bytes [exportActiveProfile] would write: the JSON
  /// and the files on this device it would carry. Reads no file's content.
  Future<int> estimateExport();

  /// S5-3f: removes the archive of [file] from the app's folder (it holds
  /// the data in the clear). Nothing for a JSON export.
  Future<void> discardExport(ExportFile file);

  /// Restores [text]. A profile that is not on this device is created with its
  /// original ids ([choice] is ignored). The active profile needs a [choice];
  /// the change is one atomic command, audited, and can be undone.
  Future<RestoreOutcome> restore(String text, {RestoreChoice? choice});

  /// Whether the active profile keeps a pre-restore state to go back to.
  Future<bool> canUndoRestore();

  /// Brings the active profile back to the state before the last restore.
  /// Changes made after that restore are moved to the trash or reverted.
  Future<RestoreOutcome> undoLastRestore();
}

/// Platform file dialogs, kept behind a port so `ui` stays free of plugins.
abstract interface class FileGateway {
  /// Lets the user choose where to save [text]. Returns false if cancelled.
  Future<bool> saveText(String suggestedName, String text);

  /// Lets the user choose a LifeFlow export (`.json` or, P05a T9, `.zip`)
  /// and returns the path of a file this app can read, or null if cancelled.
  /// Throws [FileTooLarge] above [maxBytes]. S5-3f (ADR-0156): the file is
  /// not read into memory here (on Android the picker gives a copy in the
  /// app's cache; [releaseExport] removes it).
  Future<String?> pickExportPath({required int maxBytes});
  /// S5-3f: lets the user choose where to save the file at [path] (an
  /// export's `.zip`), and copies it there as a stream. False if cancelled.
  Future<bool> saveFileFrom(String suggestedName, String path, {String mime = 'application/octet-stream'});
  /// S5-3f: lets go of the file [pickExportPath] gave (a copy the picker made
  /// is removed; the person's own file is never touched).
  Future<void> releaseExport(String path);

  /// P05a T8: lets the user choose a file to attach to a document; null if
  /// cancelled. Throws [FileTooLarge] above [maxBytes], before reading it.
  Future<PickedFile?> pickFile({required int maxBytes});

  /// P05a T8: lets the user choose where to save a copy of an attachment.
  /// Returns false if cancelled.
  Future<bool> saveBytes(String suggestedName, Uint8List bytes, {String mime = 'application/octet-stream'});
}

/// A file the user picked: its name, its type as far as it is known, and
/// its bytes.
class PickedFile {
  const PickedFile({required this.name, required this.mime, required this.bytes});
  final String name;
  final String mime;
  final Uint8List bytes;
}

/// P05a T9 (ADR-0074): the largest export file picked for a restore: a
/// `.zip` with its files (the JSON inside stays under its own 64 MB cap).
/// S5-3b (ADR-0152): 1 GB (was 256 MB; sketches and their images grow it), the
/// same on Android and Windows.
/// S5-3f (ADR-0156): 2 GB, the owner's choice: the archive is now read and
/// written on disk, one file at a time, so memory no longer bounds it.
const maxExportFileBytes = 2 * 1024 * 1024 * 1024;

/// S5-3f (ADR-0156): above this an export says how large it will be and asks
/// first (the owner's requirement).
const exportWarnBytes = 100 * 1024 * 1024;

class FileTooLarge implements Exception {
  const FileTooLarge();
}

/// Result of the startup at-rest encryption self-check, as the UI needs it
/// (ADR-0021). Mirrors infrastructure's AtRestStatus without exposing it.
class StorageNotice {
  const StorageNotice({
    required this.atRestEncrypted,
    required this.trackedException,
    this.message,
  });

  final bool atRestEncrypted;

  /// True for the sanctioned Windows-MVP plain-DB exception.
  final bool trackedException;

  /// Human-readable warning; null when nothing needs showing.
  final String? message;

  bool get needsAttention => !atRestEncrypted && message != null;
}
