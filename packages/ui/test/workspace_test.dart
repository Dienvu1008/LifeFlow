// WS1 (ADR-0123): the workspace on a wide window: a sidebar (folded,
// resized) and tabs (screens and pages), each page in its own tab.
import 'package:application/application.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/workspace/workspace.dart';

import 'fake_world.dart';
import 'nav.dart';

FakeWorld world({bool workspace = true}) {
  final w = FakeWorld(
    tasks: {
      'A': [task('t', 'Visa'), task('u', 'Rent')]
    },
    profiles: [profile('A', 'Guest')],
    activeId: 'A',
  );
  w.look = AppearanceSettings(workspace: workspace);
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w, {double width = 1300}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Finder tab(String key) => find.byKey(ValueKey('ws-tab-$key'));

PageTab page(String key) => PageTab(key: key, title: key, icon: Icons.task_alt, builder: (_) => Text(key));

void main() {
  group('the tabs', () {
    test('a page opens after the active tab; opened again it is shown, not doubled', () {
      final c = WorkspaceController();
      c.showScreen(0);
      c.showScreen(1);
      c.activate('screen:0');
      c.openPage(page('task:a'));
      expect(c.state.tabs.map((t) => t.key), ['screen:0', 'task:a', 'screen:1']);
      final again = c.openPage(page('task:a'));
      expect(c.state.tabs, hasLength(3));
      expect(identical(again, c.state.tabs[1]), isTrue);
      c.activate('screen:1');
      c.showScreen(0);
      expect(c.state.active, 'screen:0');
    });

    test('closing: the left one is shown; the last screen stays; a page always closes and says so', () async {
      final c = WorkspaceController();
      c.showScreen(0);
      final p = c.openPage(page('task:a'));
      var closed = false;
      p.closed.then((_) => closed = true);
      expect(c.canClose(c.state.tabs.first), isFalse, reason: 'the last screen');
      c.close('screen:0');
      expect(c.state.tabs, hasLength(2));
      c.close('task:a');
      await Future<void>.delayed(Duration.zero);
      expect(closed, isTrue);
      expect(c.state.tabs.map((t) => t.key), ['screen:0']);
      expect(c.state.active, 'screen:0');
      c.showScreen(2);
      c.showScreen(4);
      c.activate('screen:2');
      c.close('screen:2');
      expect(c.state.active, 'screen:0', reason: 'the one on its left');
      c.closeWhere((t) => t.key == 'screen:4');
      expect(c.state.tabs.map((t) => t.key), ['screen:0']);
    });
  });

  testWidgets('a wide window: the screen in a tab; another screen from the sidebar is another tab', (tester) async {
    await pump(tester, world());
    expect(find.byKey(const Key('ws-tabs-0')), findsOneWidget);
    expect(tab('screen:0'), findsOneWidget);
    await goToTab(tester, 'Timeline');
    expect(tab('screen:1'), findsOneWidget);
    expect(tab('screen:0'), findsOneWidget);
    await tester.tap(tab('screen:0'));
    await tester.pumpAndSettle();
    expect(find.text('Visa'), findsWidgets, reason: 'the Overview again');
    await tester.tap(find.byKey(const ValueKey('ws-close-screen:1')));
    await tester.pumpAndSettle();
    expect(tab('screen:1'), findsNothing);
    expect(find.byKey(const ValueKey('ws-close-screen:0')), findsNothing, reason: 'the last screen stays');
  });

  testWidgets('a task opens as a tab; the Overview stays as it was; the page\'s own pop closes its tab', (tester) async {
    final w = world();
    await pump(tester, w);
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(tab('task:t'), findsOneWidget);
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    expect(find.descendant(of: tab('task:t'), matching: find.text('Visa')), findsOneWidget);
    // The Overview is a tab of its own, kept.
    await tester.tap(tab('screen:0'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('task-page')), findsNothing);
    await tester.tap(find.text('Rent'));
    await tester.pumpAndSettle();
    expect(tab('task:u'), findsOneWidget);
    // Opened again: the same tab.
    await tester.tap(tab('screen:0'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('task-t')));
    await tester.pumpAndSettle();
    expect(tab('task:t'), findsOneWidget);
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    // Trashing it from its page pops the page: the tab closes.
    await tester.tap(find.byKey(const Key('task-page-trash')));
    await tester.pumpAndSettle();
    expect(w.calls, contains('trash:t'));
    expect(tab('task:t'), findsNothing);
    expect(tab('task:u'), findsOneWidget);
  });

  testWidgets('a task\'s tab follows its title; the sidebar\'s screen shows it again from a page tab', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('task-page-rename')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Visa for Japan');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(find.descendant(of: tab('task:t'), matching: find.text('Visa for Japan')), findsOneWidget);
    // The Overview is the router's screen already: the sidebar shows its tab.
    await goToTab(tester, 'Overview');
    expect(find.byKey(const Key('task-page')), findsNothing);
    expect(tab('task:t'), findsOneWidget, reason: 'the task\'s tab stays');
  });

  testWidgets('a middle click closes a tab', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    final g = await tester.startGesture(tester.getCenter(tab('task:t')), kind: PointerDeviceKind.mouse, buttons: kMiddleMouseButton);
    await g.up();
    await tester.pumpAndSettle();
    expect(tab('task:t'), findsNothing);
  });

  testWidgets('a time of the Timeline: its sheet, then its page as a tab', (tester) async {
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
    await pump(tester, w);
    await goToTab(tester, 'Timeline');
    await tester.tap(find.text('Visa').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sheet-open-time')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('time-sheet')), findsNothing);
    expect(tab('time:t@$testToday#'), findsOneWidget);
    expect(find.byKey(const Key('task-time-page')), findsOneWidget);
    // "See the whole task" from it: another tab.
    await tester.tap(find.byKey(const Key('time-open-whole')));
    await tester.pumpAndSettle();
    expect(tab('task:t'), findsOneWidget);
  });

  testWidgets('the sidebar folds to icons and its edge changes its width', (tester) async {
    await pump(tester, world());
    double railWidth() => tester.getSize(find.byKey(const Key('nav-rail'))).width;
    final wide = railWidth();
    await tester.drag(find.byKey(const Key('ws-sidebar-edge')), const Offset(80, 0));
    await tester.pumpAndSettle();
    expect(railWidth(), greaterThan(wide + 40));
    await tester.drag(find.byKey(const Key('ws-sidebar-edge')), const Offset(-400, 0));
    await tester.pumpAndSettle();
    expect(railWidth(), closeTo(minSidebarWidth, 1));
    await tester.tap(find.byKey(const Key('ws-fold')));
    await tester.pumpAndSettle();
    expect(railWidth(), lessThan(minSidebarWidth * 0.7), reason: 'icons only');
    expect(find.byKey(const Key('ws-sidebar-edge')), findsNothing);
  });

  testWidgets('a narrow window, or the setting off: no tabs; a task opens over everything', (tester) async {
    await pump(tester, world(), width: 800);
    expect(find.byKey(const Key('ws-tabs-0')), findsNothing);
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    expect(find.byIcon(Icons.close), findsWidgets, reason: 'a page over everything, with its close button');
  });

  testWidgets('the setting off on a wide window: one screen at a time; the switch is in Appearance', (tester) async {
    final w = world(workspace: false);
    await pump(tester, w);
    expect(find.byKey(const Key('ws-tabs-0')), findsNothing);
    await goToTab(tester, 'Settings');
    await tester.scrollUntilVisible(find.byKey(const Key('appearance-workspace')), 200,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.byKey(const Key('appearance-workspace')));
    await tester.pumpAndSettle();
    expect(w.look.workspace, isTrue);
    expect(find.byKey(const Key('ws-tabs-0')), findsOneWidget);
  });
}
