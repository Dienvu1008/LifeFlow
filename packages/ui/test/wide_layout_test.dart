// WS4a (ADR-0126): wide panes keep lists, forms and pages at a readable
// width; each pane measures itself; a tablet gets room for fingers; a
// computer's tooltips tell the keys.
import 'package:application/application.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/screens/overview_view.dart' show OverviewView;
import 'package:ui/src/widgets/readable_width.dart';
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

Future<void> pump(WidgetTester tester, FakeWorld w, {double width = 1400}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Finder tab(String key) => find.byKey(ValueKey('ws-tab-$key'));
final desktop = TargetPlatformVariant.only(TargetPlatform.windows);
final tablet = TargetPlatformVariant.only(TargetPlatform.android);

Future<void> pumpReadable(WidgetTester tester, double width, ScrollController scroll, {TextEditingController? field}) async {
  tester.view.physicalSize = Size(width, 600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: ReadableWidth(
        child: ListView(key: const Key('list'), controller: scroll, children: [
          if (field != null) TextField(key: const Key('field'), controller: field),
          for (var i = 0; i < 60; i++) SizedBox(height: 40, child: Text('row $i')),
        ]),
      ),
    ),
  ));
  await tester.pumpAndSettle();
}

void main() {
  group('the readable width', () {
    testWidgets('wide: no wider than 840, in the middle; narrow: all of it', (tester) async {
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      await pumpReadable(tester, 1200, scroll);
      final wide = tester.getRect(find.byKey(const Key('list')));
      expect(wide.width, readableWidth);
      expect(wide.left, (1200 - readableWidth) / 2);
      await pumpReadable(tester, 600, scroll);
      expect(tester.getRect(find.byKey(const Key('list'))).width, 600);
    });

    testWidgets('a mouse wheel over a margin scrolls the list; over the list, once', (tester) async {
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      await pumpReadable(tester, 1200, scroll);
      Future<void> wheel(Offset at) async {
        final m = TestPointer(1, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(m.hover(at));
        await tester.sendEventToBinding(m.scroll(const Offset(0, 120)));
        await tester.pumpAndSettle();
      }

      await wheel(const Offset(40, 300));
      expect(scroll.offset, 120, reason: 'the left margin');
      await wheel(const Offset(1160, 300));
      expect(scroll.offset, 240, reason: 'the right margin');
      await wheel(const Offset(600, 300));
      expect(scroll.offset, 360, reason: 'the list itself, not twice');
    });

    testWidgets('what is typed stays when the pane gets narrower than the width', (tester) async {
      final scroll = ScrollController();
      final field = TextEditingController();
      addTearDown(scroll.dispose);
      addTearDown(field.dispose);
      await pumpReadable(tester, 1200, scroll, field: field);
      await tester.tap(find.byKey(const Key('field')));
      await tester.enterText(find.byKey(const Key('field')), 'half a thought');
      final state = tester.state(find.byType(EditableText));
      tester.view.physicalSize = const Size(600, 600);
      await tester.pumpAndSettle();
      expect(identical(tester.state(find.byType(EditableText)), state), isTrue, reason: 'the same field, not a new one');
      expect(field.text, 'half a thought');
    });
  });

  testWidgets('the Overview in a wide pane is no wider than 840; in a narrow window it fills it', (tester) async {
    await pump(tester, world());
    expect(tester.getSize(find.byType(OverviewView)).width, readableWidth);
    tester.view.physicalSize = const Size(700, 900);
    await tester.pumpAndSettle();
    final all = tester.getSize(find.ancestor(of: find.byType(OverviewView), matching: find.byType(ReadableWidth))).width;
    expect(all, lessThan(readableWidth));
    expect(tester.getSize(find.byType(OverviewView)).width, all);
  });

  testWidgets('Documents: the list at the readable width; the grid uses all of the pane', (tester) async {
    final w = world();
    w.documents.put('Du lịch');
    await pump(tester, w);
    await goToTab(tester, 'Documents');
    expect(tester.getSize(find.byKey(const Key('doc-tree'))).width, readableWidth);
    w.documentsLayoutValue = DocumentsLayout.grid;
    await tester.tap(find.byKey(const Key('docs-layout')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('docs-layout-grid')));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byKey(const Key('doc-grid'))).width, greaterThan(readableWidth + 100));
  });

  testWidgets('a task\'s page in a tab under two columns\' width is no wider than 840', (tester) async {
    // WS4b: from 1080 it is in two columns (two_columns_test).
    await pump(tester, world(), width: 1300);
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    final list = find.descendant(of: find.byKey(const Key('task-page')), matching: find.byType(ListView)).first;
    expect(tester.getSize(list).width, readableWidth);
  });

  testWidgets('each pane measures itself: the Calendar shows a month in a wide pane, a week in a narrow one', (tester) async {
    await pump(tester, world(), width: 1150);
    await goToTab(tester, 'Calendar');
    expect(find.byKey(const Key('calendar-month')), findsOneWidget, reason: 'one pane: wide');
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ws-tabs-1')), findsOneWidget);
    expect(find.byKey(const Key('calendar-month')), findsNothing, reason: 'two panes of some 440: each is narrow');
  }, variant: desktop);

  group('a tablet', () {
    testWidgets('a taller tab bar, a wider border, a full-size close button; no keys in tooltips', (tester) async {
      await pump(tester, world());
      await tester.tap(find.text('Visa'));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const ValueKey('ws-tabs-0'))).height, 48);
      final close = tester.getSize(find.byKey(const ValueKey('ws-close-task:t')));
      expect(close.width, greaterThanOrEqualTo(48));
      expect(find.byTooltip('Close'), findsWidgets);
      await tester.tap(find.byKey(const ValueKey('ws-split-0')));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const ValueKey('ws-divider-0'))).width, 16);
      expect(tester.getSize(find.byKey(const Key('ws-sidebar-edge'))).width, 16);
    }, variant: tablet);

    testWidgets('a swipe does not drag a tab; a long press does; a long press let go offers the menu', (tester) async {
      await pump(tester, world());
      await tester.tap(find.text('Visa'));
      await tester.pumpAndSettle();
      final edge = tester.getCenter(find.byKey(const Key('ws-new-pane')));
      // A swipe: no new pane.
      final swipe = await tester.startGesture(tester.getCenter(tab('task:t')));
      await swipe.moveBy(const Offset(30, 0));
      await tester.pump();
      await swipe.moveTo(edge);
      await tester.pump();
      await swipe.up();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('ws-tabs-1')), findsNothing);
      // A long press, let go where it was: the menu.
      final still = await tester.startGesture(tester.getCenter(tab('task:t')));
      await tester.pump(const Duration(milliseconds: 700));
      await still.up();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('ws-menu-close')), findsOneWidget);
      await tester.tapAt(const Offset(5, 890));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('ws-menu-close')), findsNothing);
      expect(tab('task:t'), findsOneWidget, reason: 'it did not move');
      // A long press, then a drag to the right edge: a new pane.
      final drag = await tester.startGesture(tester.getCenter(tab('task:t')));
      await tester.pump(const Duration(milliseconds: 700));
      await drag.moveBy(const Offset(30, 0));
      await tester.pump();
      await drag.moveTo(edge);
      await tester.pump();
      await drag.up();
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byKey(const ValueKey('ws-tabs-1')), matching: tab('task:t')), findsOneWidget);
    }, variant: tablet);
  });

  testWidgets('a computer: the tab bar as before; tooltips tell the keys', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byKey(const ValueKey('ws-tabs-0'))).height, 40);
    expect(find.byTooltip('Close (Ctrl+W)'), findsWidgets);
    expect(find.byTooltip(r'Open to the side (Ctrl+\)'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byKey(const ValueKey('ws-divider-0'))).width, 6);
  }, variant: desktop);

  testWidgets('a Mac: the keys with ⌘', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Close (⌘W)'), findsWidgets);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
}
