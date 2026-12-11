// WS2 (ADR-0124): panes side by side in the workspace: a page or a screen
// opened to the side, the border between panes dragged, tabs dragged from
// one pane to another, and a narrow window showing the active pane alone.
import 'package:application/application.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/workspace/workspace.dart';
import 'fake_world.dart';
import 'nav.dart';

FakeWorld world() {
  final w = FakeWorld(
    tasks: {
      'A': [task('t', 'Visa'), task('u', 'Rent')]
    },
    profiles: [profile('A', 'Guest')],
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

/// A computer (the tests' platform is Android otherwise): a mouse drags tabs.
final desktop = TargetPlatformVariant.only(TargetPlatform.windows);

Finder tab(String key) => find.byKey(ValueKey('ws-tab-$key'));
Finder tabIn(int pane, String key) => find.descendant(of: find.byKey(ValueKey('ws-tabs-$pane')), matching: tab(key));
Finder divider(int i) => find.byKey(ValueKey('ws-divider-$i'));
PageTab page(String key) => PageTab(key: key, title: key, icon: Icons.task_alt, builder: (_) => Text(key));
List<List<String>> keys(WorkspaceController c) => [for (final p in c.state.panes) [for (final t in p.tabs) t.key]];

/// Drags the tab [key] (a mouse drag) to [to].
Future<void> dragTab(WidgetTester tester, Finder from, Offset to) async {
  final g = await tester.startGesture(tester.getCenter(from), kind: PointerDeviceKind.mouse);
  await tester.pump();
  await g.moveBy(const Offset(20, 0));
  await tester.pump();
  await g.moveTo(to);
  await tester.pump();
  await g.up();
  await tester.pumpAndSettle();
}

void main() {
  group('the panes', () {
    test('a page to the side makes a pane on the right; then the next; at the most, the neighbour', () {
      final c = WorkspaceController();
      c.showScreen(0);
      c.openPage(page('task:a'), toSide: true);
      expect(keys(c), [
        ['screen:0'],
        ['task:a']
      ]);
      expect(c.state.activePane, 1);
      expect(c.state.sizes, [0.5, 0.5]);
      c.openPage(page('task:b'), toSide: true);
      expect(keys(c), hasLength(3));
      expect(c.state.sizes.every((s) => (s - 1 / 3).abs() < 1e-9), isTrue);
      // Three panes (a computer's most): to the side of the last is its left.
      c.openPage(page('task:c'), toSide: true);
      expect(keys(c), [
        ['screen:0'],
        ['task:a', 'task:c'],
        ['task:b']
      ]);
      // Opened again without Ctrl: the pane that has it shows it.
      final again = c.openPage(page('task:b'));
      expect(c.state.activePane, 2);
      expect(identical(again, c.state.panes[2].tabs.single), isTrue);
    });

    test('a tablet has two panes at most', () {
      final c = WorkspaceController()..maxPanes = maxPanesTouch;
      c.showScreen(0);
      c.openPage(page('task:a'), toSide: true);
      c.openPage(page('task:b'), toSide: true);
      expect(keys(c), [
        ['screen:0', 'task:b'],
        ['task:a']
      ]);
      c.move('task:b', from: 0, to: 2);
      expect(keys(c), hasLength(2), reason: 'no third pane');
    });

    test('open to the side: a page as its own copy, a screen as another view; the same tab is not doubled', () {
      final c = WorkspaceController();
      c.showScreen(1);
      final p = c.openPage(page('task:a'));
      c.openToSide('task:a', from: 0);
      final copy = c.state.panes[1].tabs.single;
      expect(copy, isA<PageTab>());
      expect(identical(copy, p), isFalse);
      c.openToSide('screen:1', from: 0);
      expect(keys(c)[1], ['task:a', 'screen:1']);
      c.openToSide('task:a', from: 0);
      expect(keys(c)[1], ['task:a', 'screen:1'], reason: 'shown, not doubled');
      expect(c.state.panes[1].active, 'task:a');
      // Moved onto a pane that has it: shown there, left where it was.
      c.activate('screen:1', pane: 1);
      c.move('task:a', from: 0, to: 1);
      expect(keys(c), [
        ['screen:1', 'task:a'],
        ['task:a', 'screen:1']
      ]);
      expect(c.state.panes[1].active, 'task:a');
    });

    test('moving: to another pane, to a new pane on the right; an emptied pane goes', () {
      final c = WorkspaceController();
      c.showScreen(0);
      c.openPage(page('task:a'));
      c.openPage(page('task:b'));
      c.move('task:b', from: 0, to: 1);
      expect(keys(c), [
        ['screen:0', 'task:a'],
        ['task:b']
      ]);
      c.move('task:a', from: 0, to: 1, before: 'task:b');
      expect(keys(c)[1], ['task:a', 'task:b']);
      expect(c.state.panes[0].active, 'screen:0', reason: 'the one on its left');
      c.move('task:a', from: 1, to: 1);
      expect(keys(c)[1], ['task:b', 'task:a'], reason: 'to the end of its own pane');
      // The router's last screen stays in the first pane.
      c.move('screen:0', from: 0, to: 1);
      expect(keys(c)[0], ['screen:0']);
      c.move('task:a', from: 1, to: 0);
      c.move('task:b', from: 1, to: 0);
      expect(keys(c), [
        ['screen:0', 'task:a', 'task:b']
      ]);
      expect(c.state.sizes, [1.0]);
      expect(c.state.activePane, 0);
    });

    test('closing the last tab of a pane removes it; the sizes add up again', () async {
      final c = WorkspaceController();
      c.showScreen(0);
      final a = c.openPage(page('task:a'), toSide: true);
      c.openPage(page('task:b'), toSide: true);
      c.resize(0, 0.1);
      var closed = false;
      a.closed.then((_) => closed = true);
      c.close('task:a', pane: 1);
      await Future<void>.delayed(Duration.zero);
      expect(closed, isTrue);
      expect(keys(c), [
        ['screen:0'],
        ['task:b']
      ]);
      expect(c.state.sizes.fold<double>(0, (s, x) => s + x), closeTo(1, 1e-9));
      expect(c.state.activePane, 1, reason: 'the pane that was active moved left');
      c.closeWhere((t) => t is PageTab);
      expect(keys(c), [
        ['screen:0']
      ]);
    });

    test('resizing keeps each pane at a fifth or more; even again', () {
      final c = WorkspaceController();
      c.showScreen(0);
      c.openPage(page('task:a'), toSide: true);
      c.resize(0, 0.2);
      expect(c.state.sizes[0], closeTo(0.7, 1e-9));
      expect(c.state.sizes[1], closeTo(0.3, 1e-9));
      c.resize(0, 0.5);
      expect(c.state.sizes[1], closeTo(minPaneShare, 1e-9));
      c.resize(0, -2);
      expect(c.state.sizes[0], closeTo(minPaneShare, 1e-9));
      c.resize(1, 0.1);
      expect(c.state.sizes[0], closeTo(minPaneShare, 1e-9), reason: 'no border there');
      c.evenSizes();
      expect(c.state.sizes, [0.5, 0.5]);
    });
  });

  testWidgets('Ctrl+click on a task opens it in a pane on the side; the Overview stays', (tester) async {
    await pump(tester, world());
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.tap(find.text('Visa'));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsOneWidget);
    expect(tabIn(1, 'task:t'), findsOneWidget);
    expect(tabIn(0, 'screen:0'), findsOneWidget);
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    expect(find.text('Rent'), findsOneWidget, reason: 'the Overview beside it');
    // A plain click on the other: in the pane that has the focus (the side).
    await tester.tap(find.text('Rent'));
    await tester.pumpAndSettle();
    expect(tabIn(0, 'task:u'), findsOneWidget, reason: 'a click in the first pane gave it the focus');
  });

  testWidgets('the split button shows the screen on the side too; the border drags and double-clicks even', (tester) async {
    await pump(tester, world());
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await tester.pumpAndSettle();
    expect(tabIn(1, 'screen:0'), findsOneWidget);
    expect(find.text('Visa'), findsNWidgets(2), reason: 'two views of the Overview');
    double width(int pane) => tester.getSize(find.byKey(ValueKey('ws-pane-$pane'))).width;
    final before = width(0);
    await tester.drag(divider(0), const Offset(150, 0));
    await tester.pumpAndSettle();
    expect(width(0), greaterThan(before + 100));
    expect(width(1), lessThan(before - 100));
    await tester.tap(divider(0));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(divider(0));
    await tester.pumpAndSettle();
    expect((width(0) - before).abs(), lessThan(2), reason: 'even again');
  });

  testWidgets('a tab dragged to the right edge makes a pane; dragged back, the pane goes', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(tabIn(0, 'task:t'), findsOneWidget);
    final edge = tester.getRect(find.byKey(const Key('ws-new-pane')));
    await dragTab(tester, tab('task:t'), edge.center);
    expect(tabIn(1, 'task:t'), findsOneWidget);
    expect(tabIn(0, 'task:t'), findsNothing);
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    // Back onto the first pane's tabs.
    await dragTab(tester, tab('task:t'), tester.getCenter(tab('screen:0')));
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsNothing);
    expect(tabIn(0, 'task:t'), findsOneWidget);
  }, variant: desktop);

  testWidgets('the tab menu: open to the side, move right and left, close the others', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Timeline');
    await tester.tap(tab('screen:0'));
    await tester.pumpAndSettle();
    Future<void> menu(String key, String item) async {
      await tester.tap(tab(key), buttons: kSecondaryButton);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key(item)));
      await tester.pumpAndSettle();
    }

    await menu('screen:1', 'ws-menu-right');
    expect(tabIn(1, 'screen:1'), findsOneWidget);
    expect(tabIn(0, 'screen:1'), findsNothing);
    int routerScreen() => tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex!;
    expect(routerScreen(), 0);
    await menu('screen:1', 'ws-menu-left');
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsNothing);
    expect(tabIn(0, 'screen:1'), findsOneWidget);
    expect(routerScreen(), 1, reason: 'the first pane shows it: the router follows');
    await menu('screen:0', 'ws-menu-side');
    expect(tabIn(1, 'screen:0'), findsOneWidget);
    expect(tabIn(0, 'screen:0'), findsOneWidget, reason: 'still in the first pane');
    // Moving the first pane's screen away: the router follows the one left.
    await menu('screen:1', 'ws-menu-others');
    expect(tabIn(0, 'screen:0'), findsNothing);
    expect(tabIn(0, 'screen:1'), findsOneWidget);
    expect(find.byKey(const ValueKey('ws-close-screen:1')), findsNothing, reason: 'its last screen');
  });

  testWidgets('a window under 1100: the active pane alone; a destination brings the first back', (tester) async {
    await pump(tester, world(), width: 1000);
    expect(find.byKey(const ValueKey('ws-split-0')), findsNothing);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.tap(find.text('Visa'));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    expect(find.text('Rent').hitTestable(), findsNothing, reason: 'the Overview\'s pane is out of sight');
    expect(divider(0), findsNothing);
    await goToTab(tester, 'Overview');
    expect(find.text('Rent').hitTestable(), findsOneWidget);
    expect(find.byKey(const Key('task-page')).hitTestable(), findsNothing);
    // Wide again: both, side by side.
    tester.view.physicalSize = const Size(1400, 900);
    await tester.pumpAndSettle();
    expect(divider(0), findsOneWidget);
    expect(find.byKey(const Key('task-page')).hitTestable(), findsOneWidget);
  });

  testWidgets('a tablet: two panes at most', (tester) async {
    await pump(tester, world());
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('ws-split-1')), findsNothing);
    expect(find.byKey(const Key('ws-new-pane')), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
