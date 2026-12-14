// UX26 (ADR-0142): the navigation arranged on this device: its order (a
// destination dragged by its handle) and what it shows (untick to hide).
// The drawer and the rail follow it; Settings is always shown; "As at
// first" puts back the app's own order. Reached from the drawer's last
// entry and from Settings.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/nav_layout.dart';

import 'fake_world.dart';
import 'nav.dart';

FakeWorld world({NavLayout layout = const NavLayout()}) =>
    FakeWorld(tasks: {'A': []}, profiles: [profile('A', 'Guest')], activeId: 'A')..navLayoutValue = layout;

Future<void> pumpApp(WidgetTester tester, FakeWorld w, {Size size = const Size(400, 900)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

String _label(Widget label) => (label as Text).data!;

List<String> drawerLabels(WidgetTester tester) => [
      for (final d in tester.widgetList<NavigationDrawerDestination>(find.byType(NavigationDrawerDestination))) _label(d.label),
    ];

List<String> railLabels(WidgetTester tester) =>
    [for (final d in tester.widget<NavigationRail>(find.byKey(const Key('nav-rail'))).destinations) _label(d.label)];

/// [key] in the arrange dialog's list, scrolled to.
Future<Finder> item(WidgetTester tester, String key, {bool up = false}) async {
  final f = find.byKey(ValueKey(key));
  await tester.scrollUntilVisible(f, up ? -60 : 60,
      scrollable: find.descendant(of: find.byKey(const Key('nav-arrange-list')), matching: find.byType(Scrollable)).first);
  await tester.pumpAndSettle();
  return f;
}

void main() {
  group('the order', () {
    test('names first (each once, unknown ones left out), the others after in the app\'s order', () {
      final l = NavLayout(order: const ['calendar', 'nowhere', 'calendar', 'overview'], hidden: const {'goals', 'settings'});
      expect([for (final b in navOrderOf(l)) navKeys[b]].take(4), ['calendar', 'overview', 'timeline', 'documents']);
      expect(navOrderOf(l), hasLength(navKeys.length));
      final shown = [for (final b in navBranchesOf(l)) navKeys[b]];
      expect(shown, isNot(contains('goals')));
      expect(shown, contains('settings'), reason: 'Settings is always shown');
    });

    test('moved: to its place once moved; shown and hidden', () {
      const l = NavLayout();
      expect([for (final b in navOrderOf(navMoved(l, 2, 0))) navKeys[b]].take(3), ['calendar', 'overview', 'timeline']);
      expect([for (final b in navOrderOf(navMoved(l, 0, 2))) navKeys[b]].take(3), ['timeline', 'calendar', 'overview']);
      final hidden = navShown(l, 5, false);
      expect(hidden.hidden, {'habits'});
      expect(navShown(hidden, 5, true).hidden, isEmpty);
    });
  });

  testWidgets('the drawer follows the stored order and hides what is hidden; a tap goes where it says', (tester) async {
    await pumpApp(tester, world(layout: const NavLayout(order: ['calendar', 'documents'], hidden: {'goals', 'assistant'})));
    await openDrawer(tester);
    expect(drawerLabels(tester), ['Calendar', 'Documents', 'Overview', 'Timeline', 'Habits', 'Focus', 'Archive', 'Trash', 'Settings']);
    await tester.tap(find.descendant(of: find.byKey(const Key('nav-drawer')), matching: find.text('Documents')));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(AppBar), matching: find.text('Documents')), findsWidgets);
    await openDrawer(tester);
    final drawer = tester.widget<NavigationDrawer>(find.byKey(const Key('nav-drawer')));
    expect(drawer.selectedIndex, 1, reason: 'Documents, second here');
  });

  testWidgets('arranged from the drawer: untick to hide, drag to move, As at first; each change kept at once', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDrawer(tester);
    await tester.tap(find.byKey(const Key('nav-arrange')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('nav-arrange-dialog')), findsOneWidget);
    expect(tester.widget<Checkbox>(await item(tester, 'nav-shown-settings')).onChanged, isNull, reason: 'always shown');
    expect(tester.widget<TextButton>(find.byKey(const Key('nav-arrange-reset'))).onPressed, isNull, reason: 'nothing to undo');
    await tester.tap(await item(tester, 'nav-shown-habits'));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'settings.nav:|habits');
    // Calendar dragged above Overview.
    // Back to the top of the list.
    final list = find.descendant(of: find.byKey(const Key('nav-arrange-list')), matching: find.byType(Scrollable)).first;
    tester.state<ScrollableState>(list).position.jumpTo(0);
    await tester.pumpAndSettle();
    final handle = find.byKey(const ValueKey('nav-drag-calendar'));
    final top = tester.getTopLeft(find.byKey(const ValueKey('nav-item-overview')));
    final g = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 100));
    final x = tester.getCenter(handle).dx;
    final from = tester.getCenter(handle).dy;
    for (var y = from - 10; y > top.dy - 20; y -= 10) {
      await g.moveTo(Offset(x, y));
      await tester.pump(const Duration(milliseconds: 200));
    }
    await g.up();
    await tester.pumpAndSettle();
    expect(w.calls.last, startsWith('settings.nav:calendar,overview,timeline,'));
    expect(w.calls.last, endsWith('|habits'));
    await tester.tap(find.byKey(const Key('nav-arrange-done')));
    await tester.pumpAndSettle();
    await openDrawer(tester);
    expect(drawerLabels(tester).take(3), ['Calendar', 'Overview', 'Timeline']);
    expect(drawerLabels(tester), isNot(contains('Habits')));
    // As at first.
    await tester.tap(find.byKey(const Key('nav-arrange')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-arrange-reset')));
    await tester.pumpAndSettle();
    expect(w.navLayoutValue, const NavLayout());
    await tester.tap(find.byKey(const Key('nav-arrange-done')));
    await tester.pumpAndSettle();
    await openDrawer(tester);
    expect(drawerLabels(tester).take(3), ['Overview', 'Timeline', 'Calendar']);
  });

  testWidgets('a wide window: the rail in the same order; arranged from Settings', (tester) async {
    final w = world(layout: const NavLayout(order: ['timeline'], hidden: {'trash'}));
    await pumpApp(tester, w, size: const Size(1300, 900));
    expect(railLabels(tester).take(2), ['Timeline', 'Overview']);
    expect(railLabels(tester), isNot(contains('Trash')));
    await goToTab(tester, 'Settings');
    final tile = find.byKey(const Key('settings-nav-arrange'));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(await item(tester, 'nav-shown-trash'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-arrange-done')));
    await tester.pumpAndSettle();
    expect(railLabels(tester), contains('Trash'));
    final rail = tester.widget<NavigationRail>(find.byKey(const Key('nav-rail')));
    expect(rail.selectedIndex, railLabels(tester).indexOf('Settings'), reason: 'Settings, where it is now');
  });
}
