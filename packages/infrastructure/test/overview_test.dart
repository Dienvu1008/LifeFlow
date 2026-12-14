// P03 UX U2 (ADR-0046): lists, colours and order on a real profile store.
//   ORDER-001  containers: lists; items in no list; items of a list; subtasks
//   ORDER-002  a drop rewrites one row; a stale position is refused
//   ORDER-003  an event is never under a task (U-D1)
//   ORDER-004  a list goes to the trash with its contents and comes back with
//              the same set; an item trashed before stays in the trash
//   TASK-002   the moved subtasks count for the depth limit
import 'dart:io';

import 'package:application/application.dart';
import 'package:drift/drift.dart' show Value;
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

import 'fake_auth.dart';
import 'profile_harness.dart';

void main() {
  late Directory base;
  late ProfileDirectory dir;
  late TestHost host;
  late Services svc;
  late DriftOverviewService overview;
  late DriftOverviewQueries queries;
  late DriftEventService events;

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_overview_');
    dir = await openDirectory(base, MemoryKeys());
    host = TestHost(dir);
    await host.openActive();
    final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
    svc = Services(host, FakeAuthGateway());
    overview = DriftOverviewService(host.db, gw);
    queries = DriftOverviewQueries(host.db);
    events = DriftEventService(host.db, gw);
  });
  tearDown(() async {
    await host.close();
    await dir.close();
    if (base.existsSync()) base.deleteSync(recursive: true);
  });

  String ok(CommandResult r) {
    expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
    return (r as CommandOk).entityId;
  }

  void refused(CommandResult r, String mentions) {
    expect(r, isA<CommandFailure>());
    expect((r as CommandFailure).reason, contains(mentions));
  }

  Future<String> task(String title, {String? parent, String? list}) async =>
      ok(await svc.tasks.create(title, parentId: parent, listId: list));
  Future<String> event(String title, {String? list}) async => ok(await events.create(EventInput(
      title: title, start: SchedulePointInput.date(LocalDate(2026, 11, 12)), listId: list)));
  Future<String> list(String title) async => ok(await overview.createList(title));
  Future<List<TaskView>> tasks() => svc.queries.watchTasks().first;
  Future<List<String>> lists() async => [for (final l in await queries.watchLists().first) l.title];

  /// The titles at the top level of [listId] (null: no list), tasks and
  /// events together, in display order.
  Future<List<String>> top(String? listId) async {
    final items = [
      for (final t in await tasks())
        if (t.parentId == null && t.listId == listId) (t.orderKey, t.id, t.title),
      for (final e in await queries.watchEvents().first)
        if (e.listId == listId) (e.orderKey, e.id, e.title),
    ]..sort((a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.compareTo(b.$2));
    return [for (final i in items) i.$3];
  }

  Future<List<String>> under(String parent) async => [
        for (final t in await tasks())
          if (t.parentId == parent) t.title
      ];

  Future<Map<String, int>> versions() async => {
        for (final t in await host.db.select(host.db.tasks).get()) t.id: t.version,
        for (final e in await host.db.select(host.db.events).get()) e.id: e.version,
        for (final l in await host.db.select(host.db.taskLists).get()) l.id: l.version,
      };

  Future<int> changedSince(Map<String, int> before) async {
    final now = await versions();
    return now.entries.where((e) => before[e.key] != e.value).length;
  }

  test('lists: create at the end, rename, colour, move', () async {
    final work = await list('Work');
    final home = await list('Home');
    final fun = await list('Fun');
    expect(await lists(), ['Work', 'Home', 'Fun']);
    ok(await overview.moveList(fun));
    expect(await lists(), ['Fun', 'Work', 'Home']);
    ok(await overview.moveList(fun, afterId: work));
    expect(await lists(), ['Work', 'Fun', 'Home']);
    ok(await overview.renameList(home, 'House'));
    ok(await overview.setListColor(home, 3));
    final house = (await queries.watchLists().first).last;
    expect((house.title, house.colorIndex), ('House', 3));
    refused(await overview.renameList(home, '  '), 'title is empty');
    refused(await overview.setListColor(home, 12), 'unknown colour');
    refused(await overview.moveList(fun, afterId: fun), 'out of date');
  });

  test('ORDER-001/002: tasks and events share a container; one drop rewrites one row', () async {
    final work = await list('Work');
    await task('A');
    final b = await task('B');
    final e = await event('Meeting');
    final c = await task('C', list: work);
    expect(await top(null), ['A', 'B', 'Meeting']);
    expect(await top(work), ['C']);

    var before = await versions();
    ok(await overview.moveEvent(e, const ItemPlace.loose()));
    expect(await top(null), ['Meeting', 'A', 'B']);
    expect(await changedSince(before), 1);

    before = await versions();
    ok(await overview.moveTask(b, ItemPlace.inList(work, afterId: c)));
    expect(await top(null), ['Meeting', 'A']);
    expect(await top(work), ['C', 'B']);
    expect(await changedSince(before), 1);

    ok(await overview.moveEvent(e, ItemPlace.inList(work)));
    expect(await top(work), ['Meeting', 'C', 'B']);
    // Out of the list again, after A.
    final a = (await tasks()).firstWhere((t) => t.title == 'A').id;
    ok(await overview.moveTask(c, ItemPlace.loose(afterId: a)));
    expect(await top(null), ['A', 'C']);
    // A stale position: B is not in no list.
    refused(await overview.moveTask(a, ItemPlace.loose(afterId: b)), 'out of date');
    refused(await overview.moveTask(a, const ItemPlace.inList('nope')), 'unknown list');
  });

  test('a subtask follows its top-level task: no list of its own; moving the parent moves them', () async {
    final work = await list('Work');
    final p = await task('Plan');
    final k1 = await task('Step 1', parent: p);
    await task('Step 2', parent: p);
    // A subtask created with a list ignores it.
    final k3 = await task('Step 3', parent: p, list: work);
    ok(await overview.moveTask(p, ItemPlace.inList(work)));
    final rows = {for (final t in await tasks()) t.title: t};
    expect(rows['Plan']!.listId, work);
    expect([rows['Step 1']!.listId, rows['Step 3']!.listId], [null, null]);
    // Stored too: a subtask keeps no list of its own (LF-INV-ORDER-001).
    final stored = await (host.db.select(host.db.tasks)..where((t) => t.id.equals(k3))).getSingle();
    expect(stored.taskListId, isNull);
    expect(await under(p), ['Step 1', 'Step 2', 'Step 3']);
    // Reorder subtasks; and a subtask to the top level of a list.
    ok(await overview.moveTask(k3, ItemPlace.under(p)));
    expect(await under(p), ['Step 3', 'Step 1', 'Step 2']);
    ok(await overview.moveTask(k1, ItemPlace.inList(work, afterId: p)));
    expect(await top(work), ['Plan', 'Step 1']);
    expect(await under(p), ['Step 3', 'Step 2']);
    // The task editor's reparent to the top level keeps the list.
    final r = await svc.tasks.create('Deep', parentId: k1);
    final deep = ok(r);
    final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
    final profile = (await ProfileStore(host.db).getActiveProfile())!;
    final v = (await (host.db.select(host.db.tasks)..where((t) => t.id.equals(deep))).getSingle()).version;
    ok(await gw.execute(
        Command(
            operationId: 'reparent-deep',
            actor: ActorRef(ActorKind.owner, profile.profileId.value),
            workspaceId: profile.activeWorkspaceId.value,
            type: 'ReparentTask',
            payload: {'op': 'reparent', 'id': deep, 'newParentId': null},
            expectedVersion: Version(v),
            issuedAt: Instant.now()),
        TaskCommandHandler()));
    expect(await top(work), ['Plan', 'Step 1', 'Deep']);
  });

  test('TASK-002/003: the moved subtasks count for the depth; no cycle', () async {
    final a = await task('A');
    final b = await task('B', parent: a);
    final x = await task('X');
    final y = await task('Y', parent: x);
    await task('Z', parent: y); // X has 3 levels
    // Under B (depth 2) X would put Z at depth 5.
    refused(await overview.moveTask(x, ItemPlace.under(b)), 'max depth');
    // Under A (depth 1) Z lands at depth 4: allowed.
    ok(await overview.moveTask(x, ItemPlace.under(a)));
    refused(await overview.moveTask(a, ItemPlace.under(y)), 'cycle');
    refused(await overview.moveTask(a, ItemPlace.under(a)), 'cycle');
  });

  test('ORDER-003: an event is never under a task', () async {
    final t = await task('T');
    final e = await event('E');
    refused(await overview.moveEvent(e, ItemPlace.under(t)), 'cannot be under a task');
    // Also at the handler (the payload is untrusted).
    final profile = (await ProfileStore(host.db).getActiveProfile())!;
    final v = (await (host.db.select(host.db.events)..where((x) => x.id.equals(e))).getSingle()).version;
    final r = await DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db)).execute(
        Command(
            operationId: 'event-under',
            actor: ActorRef(ActorKind.owner, profile.profileId.value),
            workspaceId: profile.activeWorkspaceId.value,
            type: 'MoveEvent',
            payload: {'op': 'move', 'id': e, 'parentId': t},
            expectedVersion: Version(v),
            issuedAt: Instant.now()),
        const EventCommandHandler());
    refused(r, 'cannot be under a task');
    // Nor as a parent: an event id is not a task.
    refused(await overview.moveTask(t, ItemPlace.under(e)), 'unknown parent task');
  });

  test('colours: tasks and events, 0..11 or none', () async {
    final t = await task('T');
    final e = await event('E');
    ok(await overview.setTaskColor(t, 5));
    ok(await overview.setEventColor(e, 11));
    expect((await tasks()).single.colorIndex, 5);
    expect((await queries.watchEvents().first).single.colorIndex, 11);
    ok(await overview.setTaskColor(t, null));
    expect((await tasks()).single.colorIndex, isNull);
    refused(await overview.setTaskColor(t, -1), 'unknown colour');
    refused(await overview.setEventColor(e, 12), 'unknown colour');
  });

  test('ORDER-004: a list goes to the trash with its contents and comes back with the same set', () async {
    final work = await list('Work');
    final p = await task('Plan', list: work);
    await task('Step', parent: p);
    final old = await task('Old', list: work);
    await event('Meeting', list: work);
    await task('Elsewhere');
    // Trashed on its own first: stays in the trash after the list's restore.
    ok(await svc.tasks.trash(old));
    await Future<void>.delayed(const Duration(milliseconds: 1100)); // another tombstone second
    final before = await host.db.select(host.db.outbox).get();
    ok(await overview.trashList(work));
    expect(await lists(), isEmpty);
    expect([for (final t in await tasks()) t.title], ['Elsewhere']);
    expect(await queries.watchEvents().first, isEmpty);
    // One outbox row per row that changed (the list, Plan, Step, Meeting).
    expect((await host.db.select(host.db.outbox).get()).length - before.length, 4);

    ok(await overview.restoreList(work));
    expect(await lists(), ['Work']);
    expect(await top(work), ['Plan', 'Meeting']);
    expect(await under(p), ['Step']);
    expect((await tasks()).any((t) => t.title == 'Old'), isFalse);
    refused(await overview.restoreList(work), 'not found');
  });

  test('trashing a task: its subtasks take its place, in order', () async {
    final work = await list('Work');
    await task('A', list: work);
    final p = await task('P', list: work);
    await task('P1', parent: p);
    await task('P2', parent: p);
    await task('B', list: work);
    ok(await svc.tasks.trash(p));
    expect(await top(work), ['A', 'P1', 'P2', 'B']);
  });

  test('an event restored while its list is in the trash comes back in no list', () async {
    final work = await list('Work');
    final e = await event('Meeting', list: work);
    await task('Loose');
    ok(await events.trash(e));
    ok(await overview.trashList(work));
    ok(await events.restore(e));
    expect(await top(null), ['Loose', 'Meeting']);
    expect((await events.details(e))!.input.listId, isNull);
  });

  test('an item left in a trashed list (after a merge) shows and orders as in no list', () async {
    final work = await list('Work');
    final t = await task('Stranded', list: work);
    final e = await event('Stranded event', list: work);
    final a = await task('A');
    // As a merge restore can leave it: the list is a tombstone, its items live.
    await (host.db.update(host.db.taskLists)..where((l) => l.id.equals(work)))
        .write(TaskListsCompanion(deletedAt: Value(DateTime.utc(2026))));
    expect((await tasks()).firstWhere((x) => x.id == t).listId, isNull);
    expect((await queries.watchEvents().first).single.listId, isNull);
    expect(await top(null), ['Stranded', 'A', 'Stranded event']);
    ok(await overview.moveTask(a, const ItemPlace.loose()));
    expect(await top(null), ['A', 'Stranded', 'Stranded event']);
    // A drop after a stranded item is a valid position in no list.
    ok(await overview.moveTask(a, ItemPlace.loose(afterId: e)));
    expect(await top(null), ['Stranded', 'Stranded event', 'A']);
  });

  test('dogfooding F3: a task keeps notes (trimmed; empty removes them; too long is refused)', () async {
    final t = await task('Visa');
    ok(await svc.tasks.setNotes(t, '  Bring the forms\nand two photos  '));
    expect((await tasks()).single.notes, 'Bring the forms\nand two photos');
    refused(await svc.tasks.setNotes(t, 'x' * 20001), 'too long');
    ok(await svc.tasks.setNotes(t, '   '));
    expect((await tasks()).single.notes, isNull);
  });

  test('dogfooding O1/O3: drag handles, font and text size are device settings; bad values fall back', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.appearance(), const AppearanceSettings());
    await s.setAppearance(const AppearanceSettings(dragHandles: DragHandles.never, font: AppFont.inter, textScale: 1.25));
    expect(await DirectorySettingsService(dir).appearance(),
        const AppearanceSettings(dragHandles: DragHandles.never, font: AppFont.inter, textScale: 1.25));
    await dir.writeSetting('ui.font', 'comic');
    await dir.writeSetting('ui.textScale', '9');
    final back = await s.appearance();
    expect((back.font, back.textScale, back.dragHandles), (AppFont.system, 1.5, DragHandles.never));
  });

  test('UX4 (ADR-0115): the complete box on items is on by default, kept off when turned off', () async {
    final s = DirectorySettingsService(dir);
    expect((await s.appearance()).completeButton, isTrue);
    await s.setAppearance(const AppearanceSettings(completeButton: false));
    expect((await DirectorySettingsService(dir).appearance()).completeButton, isFalse);
    expect(await dir.readSetting('ui.items.completeButton'), 'false');
    await s.setAppearance(const AppearanceSettings());
    expect((await s.appearance()).completeButton, isTrue);
    // anything but "false" (an older or a damaged value) shows the box
    await dir.writeSetting('ui.items.completeButton', 'maybe');
    expect((await s.appearance()).completeButton, isTrue);
    expect(const AppearanceSettings(completeButton: false), isNot(const AppearanceSettings()));
    expect(const AppearanceSettings().copyWith(completeButton: false).completeButton, isFalse);
  });

  test('UX14: the days\' colours are a device setting; none is none; an unreadable one is none', () async {
    final s = DirectorySettingsService(dir);
    expect((await s.appearance()).dayColours, const DayColours());
    await s.setAppearance(const AppearanceSettings(dayColours: DayColours(saturday: 0xFFD32F2F, sunday: 0xFFD32F2F, dayHeader: 0xFF1976D2)));
    expect((await DirectorySettingsService(dir).appearance()).dayColours,
        const DayColours(saturday: 0xFFD32F2F, sunday: 0xFFD32F2F, dayHeader: 0xFF1976D2));
    await s.setAppearance(const AppearanceSettings(dayColours: DayColours(sunday: 0xFF1976D2)));
    expect((await s.appearance()).dayColours, const DayColours(sunday: 0xFF1976D2));
    expect(await dir.readSetting('ui.colour.saturday'), '');
    await dir.writeSetting('ui.colour.sunday', 'red');
    expect((await s.appearance()).dayColours.sunday, isNull);
    expect(const DayColours(saturday: 1).of(Weekday.saturday), 1);
    expect(const DayColours(saturday: 1, sunday: 2).of(Weekday.monday), isNull);
  });

  test('UX13: the card style is a device setting (the side bar by default; an unknown value is the default)', () async {
    final s = DirectorySettingsService(dir);
    expect((await s.appearance()).cardStyle, CardStyle.sideBar);
    await s.setAppearance(const AppearanceSettings(cardStyle: CardStyle.filled));
    expect((await DirectorySettingsService(dir).appearance()).cardStyle, CardStyle.filled);
    expect(await dir.readSetting('ui.cardStyle'), 'filled');
    await dir.writeSetting('ui.cardStyle', 'striped');
    expect((await s.appearance()).cardStyle, CardStyle.sideBar);
    expect(const AppearanceSettings(cardStyle: CardStyle.filled), isNot(const AppearanceSettings()));
  });

  test('the expand state is a device setting', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.collapsedItems(), isEmpty);
    await s.setCollapsedItems({'b', 'a'});
    expect(await DirectorySettingsService(dir).collapsedItems(), {'a', 'b'});
    await dir.writeSetting('ui.overview.collapsed', 'not json');
    expect(await s.collapsedItems(), isEmpty);
  });

  test('UX12: a point as another zone\'s clock shows it (summer time included)', () {
    const zones = KernelZoneCatalog();
    final day = LocalDate(2026, 11, 9);
    final berlin = SchedulePointInput.at(day, TimeOfDayValue(9, 0), 'Europe/Berlin');
    expect(zones.inZone(berlin, 'Asia/Ho_Chi_Minh'), SchedulePointInput.at(day, TimeOfDayValue(15, 0), 'Asia/Ho_Chi_Minh'));
    final july = SchedulePointInput.at(LocalDate(2026, 7, 1), TimeOfDayValue(9, 0), 'Europe/Berlin');
    expect(zones.inZone(july, 'Asia/Ho_Chi_Minh').time, TimeOfDayValue(14, 0));
    final late = SchedulePointInput.at(day, TimeOfDayValue(20, 0), 'Europe/Berlin');
    expect(zones.inZone(late, 'Asia/Ho_Chi_Minh').date, day.addDays(1));
    expect(zones.inZone(berlin, 'Europe/Berlin'), berlin);
    expect(zones.inZone(SchedulePointInput.date(day), 'Asia/Ho_Chi_Minh'), SchedulePointInput.date(day));
    expect(zones.inZone(berlin, 'Nowhere/Else'), berlin);
  });

  test('WS3: the workspace layout is a device setting, one per profile; null forgets it', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.workspaceLayout('p1'), isNull);
    await s.setWorkspaceLayout('p1', '{"v":1}');
    await s.setWorkspaceLayout('p2', '{"v":2}');
    expect(await DirectorySettingsService(dir).workspaceLayout('p1'), '{"v":1}');
    expect(await s.workspaceLayout('p2'), '{"v":2}');
    await s.setWorkspaceLayout('p1', null);
    expect(await s.workspaceLayout('p1'), isNull);
    expect(await s.workspaceLayout('p2'), '{"v":2}');
  });

  test('P06h: the app language is a device setting; none is the device language, and an unknown code is none', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.appLanguage(), isNull);
    await s.setAppLanguage('de');
    expect(await DirectorySettingsService(dir).appLanguage(), 'de');
    await s.setAppLanguage(null);
    expect(await s.appLanguage(), isNull, reason: 'the device language again');
    expect(await dir.readSetting('ui.language'), 'system');
    await dir.writeSetting('ui.language', 'tlh');
    expect(await s.appLanguage(), isNull);
    await dir.writeSetting('ui.language', 'system');
    expect(await s.appLanguage(), isNull);
    for (final code in ['en', 'fr', 'de', 'zh', 'ja', 'ko', 'vi', 'th', 'es', 'pt', 'nb', 'sv', 'fi', 'ru']) {
      await s.setAppLanguage(code);
      expect(await s.appLanguage(), code);
    }
    expect(() => s.setAppLanguage('no'), throwsArgumentError, reason: 'Norwegian is nb');
  });  test('P06g: how Documents are shown is a device setting; the list is the default and a bad value is the list', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.documentsLayout(), DocumentsLayout.list);
    await s.setDocumentsLayout(DocumentsLayout.grid);
    expect(await DirectorySettingsService(dir).documentsLayout(), DocumentsLayout.grid);
    await s.setDocumentsLayout(DocumentsLayout.list);
    expect(await s.documentsLayout(), DocumentsLayout.list);
    await dir.writeSetting('ui.documents.layout', 'mosaic');
    expect(await s.documentsLayout(), DocumentsLayout.list);
    await dir.writeSetting('ui.documents.layout', 'grid');
    expect(await s.documentsLayout(), DocumentsLayout.grid, reason: 'by its name');
  });
  test('UX18: the Timeline\'s layout and its skipping of empty days are device settings; list and every day by default', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.timelineLayout(), TimelineLayout.list);
    expect(await s.timelineSkipsEmptyDays(), isFalse);
    await s.setTimelineLayout(TimelineLayout.grid);
    await s.setTimelineSkipsEmptyDays(true);
    final again = DirectorySettingsService(dir);
    expect(await again.timelineLayout(), TimelineLayout.grid);
    expect(await again.timelineSkipsEmptyDays(), isTrue);
    await s.setTimelineSkipsEmptyDays(false);
    expect(await s.timelineSkipsEmptyDays(), isFalse);
    await dir.writeSetting('ui.timeline.layout', 'cards');
    expect(await s.timelineLayout(), TimelineLayout.list, reason: 'a bad value is the list');
  });
  test('UX21: the toggles closed in a document are kept on the device, per document; none by default or when unreadable', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.closedToggles('d1'), isEmpty);
    await s.setClosedToggles('d1', {'b2', 'a1'});
    expect(await DirectorySettingsService(dir).closedToggles('d1'), {'a1', 'b2'});
    expect(await s.closedToggles('d2'), isEmpty, reason: 'each document its own');
    await s.setClosedToggles('d1', {});
    expect(await s.closedToggles('d1'), isEmpty);
    await dir.writeSetting('ui.documents.closed.d1', '{not json');
    expect(await s.closedToggles('d1'), isEmpty);
  });
  test('UX26: the navigation\'s arrangement is a device setting; unreadable or odd values fall back', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.navLayout(), const NavLayout());
    await s.setNavLayout(const NavLayout(order: ['calendar', 'overview'], hidden: {'goals', 'habits'}));
    expect(await DirectorySettingsService(dir).navLayout(), const NavLayout(order: ['calendar', 'overview'], hidden: {'habits', 'goals'}));
    await s.setNavLayout(const NavLayout());
    expect(await dir.readSetting('ui.nav.layout'), '', reason: 'the app\'s own: nothing kept');
    expect(await s.navLayout(), const NavLayout());
    await dir.writeSetting('ui.nav.layout', '{not json');
    expect(await s.navLayout(), const NavLayout());
    await dir.writeSetting('ui.nav.layout', '[1, 2]');
    expect(await s.navLayout(), const NavLayout());
    await dir.writeSetting('ui.nav.layout', '{"order": ["timeline", 3, "", "timeline", "${'x' * 40}"], "hidden": "goals"}');
    expect(await s.navLayout(), const NavLayout(order: ['timeline']), reason: 'only names, once each; no hidden list');
  });

  test('UX20: where a linked document is previewed is a device setting; the sheet by default and for a bad value', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.linkPreviewStyle(), LinkPreviewStyle.sheet);
    await s.setLinkPreviewStyle(LinkPreviewStyle.popup);
    expect(await DirectorySettingsService(dir).linkPreviewStyle(), LinkPreviewStyle.popup);
    await dir.writeSetting('ui.documents.linkPreview', 'toast');
    expect(await s.linkPreviewStyle(), LinkPreviewStyle.sheet);
  });  test('P05b D7: the reading speed and the voice per language are device settings; bad values fall back', () async {
    final s = DirectorySettingsService(dir);
    expect(await s.readingSpeed(), 1.0);
    expect(await s.readingVoice('vi'), isNull);
    await s.setReadingSpeed(1.5);
    await s.setReadingVoice('vi', 'Microsoft An');
    await s.setReadingVoice('en', 'Microsoft Zira');
    final again = DirectorySettingsService(dir);
    expect(await again.readingSpeed(), 1.5);
    expect(await again.readingVoice('vi'), 'Microsoft An');
    expect(await again.readingVoice('en'), 'Microsoft Zira');
    await s.setReadingSpeed(9);
    expect(await s.readingSpeed(), 2.0, reason: 'kept within 0.5-2');
    await s.setReadingSpeed(0.1);
    expect(await s.readingSpeed(), 0.5);
    await dir.writeSetting('tts.speed', 'fast');
    expect(await s.readingSpeed(), 1.0);
    await dir.writeSetting('tts.speed', '7');
    expect(await s.readingSpeed(), 2.0, reason: 'a stored value out of bounds is clamped');
  });

  test('P05b D9: the last page of a PDF is a device setting, by its hash; bad values fall back', () async {
    final s = DirectorySettingsService(dir);
    final a = 'sha256:${'a' * 64}';
    final b = 'sha256:${'b' * 64}';
    expect(await s.lastPdfPage(a), isNull);
    await s.setLastPdfPage(a, 7);
    await s.setLastPdfPage(b, 2);
    expect(await DirectorySettingsService(dir).lastPdfPage(a), 7);
    expect(await s.lastPdfPage(b), 2);
    await s.setLastPdfPage(a, 0);
    expect(await s.lastPdfPage(a), 7, reason: 'below 1 is ignored');
    await dir.writeSetting('pdf.page.$a', 'seven');
    expect(await s.lastPdfPage(a), isNull);
    await dir.writeSetting('pdf.page.$a', '-3');
    expect(await s.lastPdfPage(a), isNull);
  });
}
