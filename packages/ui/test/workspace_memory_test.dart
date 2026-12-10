// WS3 (ADR-0125): the workspace's layout kept between starts (for each
// profile), its pages made again from their keys, and its keys: Ctrl+W,
// Ctrl+Tab, Ctrl+\ and Ctrl+P.
import 'dart:async';
import 'dart:convert';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/workspace/workspace.dart';
import 'package:ui/src/workspace/workspace_session.dart';
import 'fake_world.dart';

FakeWorld world() {
  final w = FakeWorld(
    tasks: {
      'A': [task('t', 'Visa'), task('u', 'Rent'), task('v', 'Việc nhà')],
      'B': [task('b', 'B-task')],
    },
    profiles: [profile('A', 'Guest'), profile('B', 'Work')],
    activeId: 'A',
  );
  w.look = const AppearanceSettings(workspace: true);
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w, {double width = 1400}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Finder tab(String key) => find.byKey(ValueKey('ws-tab-$key'));
Finder tabIn(int pane, String key) => find.descendant(of: find.byKey(ValueKey('ws-tabs-$pane')), matching: tab(key));
PageTab page(String key) => PageTab(key: key, title: key, icon: Icons.task_alt, builder: (_) => Text(key));
PageTab? pages(String key) => key.startsWith('task:') || key.startsWith('doc:') ? page(key) : null;
List<List<String>> keys(WorkspaceState s) => [for (final p in s.panes) [for (final t in p.tabs) t.key]];
String layout(List<List<String>> panes, {List<String?>? active, int pane = 0, List<double>? sizes, double sidebar = 256, bool folded = false}) =>
    jsonEncode({
      'v': 1,
      'panes': [
        for (final (i, tabs) in panes.indexed) {'tabs': tabs, 'active': active?[i] ?? tabs.first},
      ],
      'pane': pane,
      'sizes': sizes ?? List.filled(panes.length, 1 / panes.length),
      'sidebar': sidebar,
      'folded': folded,
    });

/// Waits for the layout to be written.
Future<void> settleLayout(WidgetTester tester) async {
  await tester.pump(layoutSaveDelay + const Duration(milliseconds: 50));
  await tester.pumpAndSettle();
}

Future<void> ctrl(WidgetTester tester, LogicalKeyboardKey key, {bool shift = false}) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  if (shift) await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
  await tester.sendKeyEvent(key);
  if (shift) await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.pumpAndSettle();
}

void main() {
  group('the layout as kept', () {
    test('written and read back: tabs, the ones shown, the focused pane, widths, the sidebar', () {
      final c = WorkspaceController();
      c.showScreen(0);
      c.showScreen(2);
      c.openPage(page('task:a'));
      c.openPage(page('doc:d'), toSide: true);
      c.resize(0, 0.1);
      final text = encodeLayout(c.state, sidebarWidth: 300, sidebarFolded: true);
      final back = decodeLayout(text, screens: 12, page: pages)!;
      expect(keys(back.state), [
        ['screen:0', 'screen:2', 'task:a'],
        ['doc:d']
      ]);
      expect([for (final p in back.state.panes) p.active], ['task:a', 'doc:d']);
      expect(back.state.activePane, 1);
      expect(back.state.sizes[0], closeTo(0.6, 1e-9));
      expect(back.sidebarWidth, 300);
      expect(back.sidebarFolded, isTrue);
    });

    test('what cannot be read is left out', () {
      final back = decodeLayout(
          layout([
            ['task:a', 'pdf:h:1:', 'screen:99', 'task:a', 'screen:-1'],
            ['pdf:x::'],
            ['doc:d', 'screen:3'],
            ['task:b'],
          ], active: ['pdf:h:1:', null, 'screen:3', null], pane: 2, sizes: [0.4, 0.2, 0.2, 0.2], sidebar: 9000),
          screens: 12,
          page: pages,
          maxPanes: 2)!;
      expect(keys(back.state), [
        ['screen:0', 'task:a'],
        ['doc:d', 'screen:3']
      ], reason: 'the first pane gets a screen; an emptied pane goes; two panes at most');
      expect(back.state.panes[0].active, 'screen:0', reason: 'its shown tab is gone: the first');
      expect(back.state.panes[1].active, 'screen:3');
      expect(back.state.activePane, 1, reason: 'the third pane kept is the second now');
      expect(back.state.sizes[0], closeTo(2 / 3, 1e-9));
      expect(back.sidebarWidth, maxSidebarWidth);
      expect([for (final p in back.state.panes) p.id], [0, 1]);
      // The focused pane is the same pane once the ones before it are left out.
      final shifted = decodeLayout(
          layout([
            ['screen:0'],
            ['pdf:x::'],
            ['task:a'],
            ['doc:d'],
          ], pane: 2),
          screens: 12,
          page: pages)!;
      expect(shifted.state.panes[shifted.state.activePane].tabs.single.key, 'task:a');
    });

    test('widths that do not fit are made even; unreadable text is nothing', () {
      final narrow = decodeLayout(layout([
        ['screen:0'],
        ['task:a']
      ], sizes: [0.95, 0.05]), screens: 12, page: pages)!;
      expect(narrow.state.sizes, [0.5, 0.5]);
      final odd = decodeLayout(layout([
        ['screen:0'],
        ['task:a']
      ], sizes: [0.5]), screens: 12, page: pages)!;
      expect(odd.state.sizes, [0.5, 0.5]);
      expect(decodeLayout('not json', screens: 12, page: pages), isNull);
      expect(decodeLayout('{"v":2,"panes":[]}', screens: 12, page: pages), isNull);
      expect(decodeLayout('{"v":1,"panes":"x"}', screens: 12, page: pages), isNull);
      expect(decodeLayout('[]', screens: 12, page: pages), isNull);
    });

    test('pages are made again from their keys; a PDF and the unknown are not', () {
      for (final k in ['task:t', 'doc:d', 'goal:g', 'event:e', 'time:t@2026-03-01#', 'etime:e@2026-03-01#x1']) {
        expect(restorePageTab(k)?.key, k);
      }
      for (final k in ['pdf:h:1:', 'what:x', 'task:', 'time:t@2026-02-30#', 'time:t#', 'time:@2026-03-01#', 'nothing']) {
        expect(restorePageTab(k), isNull, reason: k);
      }
    });

    test('restoring closes the pages left out; the next pane has a new id', () async {
      final c = WorkspaceController();
      c.showScreen(0);
      final a = c.openPage(page('task:a'));
      final b = c.openPage(page('task:b'));
      var closedA = false, closedB = false;
      a.closed.then((_) => closedA = true);
      b.closed.then((_) => closedB = true);
      c.restore(WorkspaceState(panes: [
        WorkspacePane(id: 4, tabs: [const ScreenTab(1), b], active: 'screen:1'),
      ]));
      await Future<void>.delayed(Duration.zero);
      expect(closedA, isTrue);
      expect(closedB, isFalse);
      c.openPage(page('task:c'), toSide: true);
      expect([for (final p in c.state.panes) p.id], [4, 5]);
    });

    test('Ctrl+Tab goes round the focused pane; Ctrl+W closes what it can', () {
      final c = WorkspaceController();
      c.showScreen(0);
      c.openPage(page('task:a'));
      c.openPage(page('task:b'));
      c.cycle(1);
      expect(c.state.active, 'screen:0', reason: 'round');
      c.cycle(-1);
      expect(c.state.active, 'task:b');
      c.closeActive();
      expect(c.state.active, 'task:a');
      c.closeActive();
      c.closeActive();
      expect(keys(c.state), [
        ['screen:0']
      ], reason: 'the last screen stays');
    });

    test('Ctrl+P compares without marks', () {
      expect(foldForSearch('Việc Nhà ĐÃ Xong'), 'viec nha da xong');
      expect(foldForSearch('Ærø Ñandú'), 'æro nandu');
    });
  });

  testWidgets('the layout is written a moment after a change, for the active profile', (tester) async {
    final w = world();
    await pump(tester, w);
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await tester.pumpAndSettle();
    await settleLayout(tester);
    final back = decodeLayout(w.layouts['A']!, screens: 12, page: pages)!;
    expect(keys(back.state), [
      ['screen:0', 'task:t'],
      ['task:t']
    ]);
    expect(back.state.activePane, 1);
    expect(w.layouts.containsKey('B'), isFalse);
  });

  testWidgets('at start the layout comes back: panes, pages, the router\'s screen, widths and the sidebar', (tester) async {
    final w = world();
    w.layouts['A'] = layout([
      ['screen:0', 'screen:1', 'task:t'],
      ['task:u', 'pdf:h::'],
    ], active: ['screen:1', 'task:u'], pane: 1, sizes: [0.6, 0.4], sidebar: 320);
    await pump(tester, w);
    expect(tabIn(0, 'screen:1'), findsOneWidget);
    expect(tabIn(0, 'task:t'), findsOneWidget);
    expect(tabIn(1, 'task:u'), findsOneWidget);
    expect(tab('pdf:h::'), findsNothing);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex, 1, reason: 'the router follows');
    expect(find.byKey(const Key('task-page')), findsOneWidget, reason: 'the page in the second pane');
    expect(tester.getSize(find.byKey(const Key('nav-rail'))).width, closeTo(320, 1));
    final left = tester.getSize(find.byKey(const ValueKey('ws-pane-0'))).width;
    final right = tester.getSize(find.byKey(const ValueKey('ws-pane-1'))).width;
    expect(left / (left + right), closeTo(0.6, 0.01));
  });

  testWidgets('a slow read: nothing is written over the kept layout before it is read', (tester) async {
    final w = world();
    final kept = layout([
      ['screen:0', 'task:t']
    ], active: ['task:t']);
    w.layouts['A'] = kept;
    w.layoutGate = Completer<void>();
    await pump(tester, w);
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await tester.pumpAndSettle();
    await settleLayout(tester);
    expect(w.layouts['A'], kept);
    w.layoutGate!.complete();
    await tester.pumpAndSettle();
    expect(tab('task:t'), findsOneWidget);
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsNothing, reason: 'the kept layout, not the one before');
  });

  testWidgets('times come back from the calendar; a time or an event gone says so', (tester) async {
    final w = world();
    w.calendar.range = CalendarRange(events: const [], tasks: [
      AgendaItem(
          taskId: 't',
          title: 'Visa',
          originalDate: testToday,
          start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
          isRepeating: false,
          isDone: false),
    ], conflicts: const []);
    w.layouts['A'] = layout([
      ['screen:0', 'time:t@$testToday#', 'time:x@$testToday#', 'event:gone'],
    ], active: ['time:t@$testToday#']);
    await pump(tester, w);
    expect(find.byKey(const Key('task-time-page')), findsOneWidget);
    expect(find.descendant(of: tab('time:x@$testToday#'), matching: find.text('${testToday.day}/${testToday.month}')), findsOneWidget,
        reason: 'a time whose task is gone still has its day as a title');
    await tester.tap(find.descendant(of: tab('time:x@$testToday#'), matching: find.byIcon(Icons.event_note_outlined)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ws-time-gone')), findsOneWidget);
    expect(find.descendant(of: tab('event:gone'), matching: find.text('…')), findsOneWidget, reason: 'no title: not empty');
    await tester.tap(find.descendant(of: tab('event:gone'), matching: find.byIcon(Icons.event)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ws-event-gone')), findsOneWidget);
  });

  testWidgets('another profile: its own layout; the one left is kept', (tester) async {
    final w = world();
    await pump(tester, w);
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('rail-profile')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Switch'));
    await tester.pumpAndSettle();
    expect(w.activeId, 'B');
    expect(tab('task:t'), findsNothing, reason: 'A\'s pages are not B\'s');
    expect(tab('screen:0'), findsOneWidget);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex, 0);
    final a = decodeLayout(w.layouts['A']!, screens: 12, page: pages)!;
    expect(keys(a.state).single, containsAll(['screen:0', 'task:t', 'screen:11']));
  });

  testWidgets('Ctrl+Tab, Ctrl+W and Ctrl+\\ on the focused pane', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    await ctrl(tester, LogicalKeyboardKey.tab);
    expect(find.byKey(const Key('task-page')), findsNothing, reason: 'round to the Overview');
    // Another after the Overview: [Overview, Rent, Visa].
    await tester.tap(find.text('Rent'));
    await tester.pumpAndSettle();
    await ctrl(tester, LogicalKeyboardKey.tab, shift: true);
    expect(find.byKey(const Key('task-page')), findsNothing, reason: 'back to the Overview');
    await ctrl(tester, LogicalKeyboardKey.tab, shift: true);
    expect(find.descendant(of: find.byKey(const Key('task-page')), matching: find.text('Visa')), findsWidgets,
        reason: 'round, to the last');
    await ctrl(tester, LogicalKeyboardKey.backslash);
    expect(tabIn(1, 'task:t'), findsOneWidget);
    await ctrl(tester, LogicalKeyboardKey.keyW);
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsNothing, reason: 'its only tab closed: the pane goes');
    expect(tabIn(0, 'task:t'), findsOneWidget);
  });

  testWidgets('Ctrl+P: open tabs and screens, then items as typed (without marks); Enter opens', (tester) async {
    await pump(tester, world());
    await ctrl(tester, LogicalKeyboardKey.keyP);
    expect(find.byKey(const Key('ws-quick-open')), findsOneWidget);
    expect(find.byKey(const ValueKey('ws-quick-screen:0')), findsOneWidget);
    final list = tester.widget<ListView>(find.descendant(of: find.byKey(const Key('ws-quick-open')), matching: find.byType(ListView)));
    expect((list.childrenDelegate as SliverChildListDelegate).children, hasLength(12),
        reason: 'the open tab and the 11 other screens; items once something is typed');
    // Down, then Enter: the second, the Timeline.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ws-quick-open')), findsNothing);
    expect(tab('screen:1'), findsOneWidget);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex, 1);

    await ctrl(tester, LogicalKeyboardKey.keyP);
    await tester.enterText(find.byKey(const Key('ws-quick-open-field')), 'viec');
    await tester.pump();
    expect(find.byKey(const ValueKey('ws-quick-task:v')), findsOneWidget);
    expect(find.byKey(const ValueKey('ws-quick-task:t')), findsNothing);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(tab('task:v'), findsOneWidget);

    await ctrl(tester, LogicalKeyboardKey.keyP);
    await tester.enterText(find.byKey(const Key('ws-quick-open-field')), 'viec');
    await tester.pump();
    expect(find.byKey(const ValueKey('ws-quick-task:v')), findsOneWidget, reason: 'open: as its tab, once');
    await tester.enterText(find.byKey(const Key('ws-quick-open-field')), 'zzz');
    await tester.pump();
    expect(find.byKey(const Key('ws-quick-open-nothing')), findsOneWidget);
    // Under the dialog, Ctrl+W does nothing.
    await ctrl(tester, LogicalKeyboardKey.keyW);
    expect(tab('task:v'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ws-quick-open')), findsNothing);
  });

  testWidgets('the workspace off: no keys, nothing written', (tester) async {
    final w = world();
    w.look = const AppearanceSettings(workspace: false);
    await pump(tester, w);
    await ctrl(tester, LogicalKeyboardKey.keyP);
    expect(find.byKey(const Key('ws-quick-open')), findsNothing);
    await settleLayout(tester);
    expect(w.layouts, isEmpty);
  });
}
