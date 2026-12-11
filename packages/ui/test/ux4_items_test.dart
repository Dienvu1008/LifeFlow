// UX4 (ADR-0115): Timeline and Calendar task items show the parents' titles
// and the level-1 task's colour; the complete box can be hidden, and then
// the options menu marks the item completed.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/ui.dart';

import 'fake_world.dart';
import 'nav.dart';

final today = testToday;
SchedulePointInput at(LocalDate d, int h) => SchedulePointInput.at(d, TimeOfDayValue(h, 0), testZone);

AgendaItem occ(String id, String title, {int hour = 9, int until = 11}) => AgendaItem(
      taskId: id,
      title: title,
      originalDate: today,
      start: at(today, hour),
      end: at(today, until),
      isRepeating: false,
      isDone: false,
    );

/// 1 Learn machine learning (colour 5) > 1.1 Gradient descent >
/// 1.1.2 Several variables > 1.1.2.1 Partial derivatives (own colour 2).
List<TaskView> tree() => [
      task('ml', 'Learn machine learning', color: 5),
      task('gd', 'Gradient descent', parent: 'ml'),
      task('gd2', 'Several variables', parent: 'gd', color: 9),
      task('pd', 'Partial derivatives', parent: 'gd2', color: 2),
      task('solo', 'Call the bank', color: 3),
    ];

FakeWorld world(List<AgendaItem> items, {AppearanceSettings look = const AppearanceSettings()}) {
  final w = FakeWorld(tasks: {'A': tree()}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: const [], tasks: items, conflicts: const []);
  w.look = look;
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w, String tab, {double width = 1000}) async {
  tester.view.physicalSize = Size(width, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, tab);
}

void main() {
  group('the lineage', () {
    final byId = {for (final t in tree()) t.id: t};

    test('the level-1 task first, the task last; parents\' titles; the level-1 colour', () {
      expect(lineageOf(byId, 'pd').map((t) => t.id), ['ml', 'gd', 'gd2', 'pd']);
      expect(ancestorTitlesOf(byId, 'gd2'), ['Learn machine learning', 'Gradient descent']);
      expect(ancestorTitlesOf(byId, 'ml'), isEmpty);
      expect(ancestorTitlesOf(byId, 'nobody'), isEmpty);
      expect(shownColorIndexOf(byId, 'pd'), 5, reason: 'its own 2 is not shown');
      expect(shownColorIndexOf(byId, 'gd'), 5);
      expect(shownColorIndexOf(byId, 'solo'), 3);
      expect(shownColorIndexOf(byId, 'nobody'), isNull);
    });

    test('a missing parent ends the line there; a cycle does not hang', () {
      final orphan = {'x': task('x', 'Orphan', parent: 'gone', color: 1)};
      expect(lineageOf(orphan, 'x').map((t) => t.id), ['x']);
      expect(shownColorIndexOf(orphan, 'x'), 1);
      final loop = {'a': task('a', 'A', parent: 'b'), 'b': task('b', 'B', parent: 'a')};
      expect(lineageOf(loop, 'a').map((t) => t.id).toSet(), {'a', 'b'});
    });
  });

  group('the Timeline', () {
    testWidgets('a level-3 task shows its parents above its title, and the level-1 colour', (tester) async {
      await pump(tester, world([occ('gd2', 'Several variables')]), 'Timeline');
      final path = find.byKey(const ValueKey('path-gd2'));
      expect(tester.widget<Text>(path).data, 'Learn machine learning / Gradient descent');
      expect(tester.getTopLeft(path).dy, lessThan(tester.getTopLeft(find.text('Several variables')).dy));
      final ctx = tester.element(find.text('Several variables'));
      final bars = tester.widgetList<DecoratedBox>(find.byType(DecoratedBox)).map((d) => switch (d.decoration) { BoxDecoration(border: BorderDirectional(:final start)) => start.color, _ => null }).toList();
      expect(bars, contains(itemColorOf(ctx, 5)));
      expect(bars, isNot(contains(itemColorOf(ctx, 9))));
    });

    testWidgets('a level-1 task has no path line', (tester) async {
      await pump(tester, world([occ('solo', 'Call the bank')]), 'Timeline');
      expect(find.byKey(const ValueKey('path-solo')), findsNothing);
    });

    testWidgets('the box by default, and no such menu entry', (tester) async {
      await pump(tester, world([occ('solo', 'Call the bank')]), 'Timeline');
      expect(find.bySemanticsLabel('Complete Call the bank'), findsOneWidget);
      await tester.tap(find.byTooltip('Actions for Call the bank'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('menu-toggle-done')), findsNothing);
    });

    testWidgets('the box hidden: the menu marks it completed', (tester) async {
      final w = world([occ('solo', 'Call the bank')], look: const AppearanceSettings(completeButton: false));
      await pump(tester, w, 'Timeline');
      expect(find.bySemanticsLabel('Complete Call the bank'), findsNothing);
      expect(find.byType(Checkbox), findsNothing);
      await tester.tap(find.byTooltip('Actions for Call the bank'));
      await tester.pumpAndSettle();
      expect(find.text('Mark as completed'), findsOneWidget);
      await tester.tap(find.text('Mark as completed'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'complete:solo:false');
    });

    testWidgets('a done item, box hidden: the menu marks it not completed', (tester) async {
      final done = AgendaItem(
          taskId: 'solo', title: 'Call the bank', originalDate: today, start: at(today, 9), isRepeating: true, isDone: true);
      final w = world([done], look: const AppearanceSettings(completeButton: false));
      await pump(tester, w, 'Timeline');
      await tester.tap(find.byTooltip('Actions for Call the bank'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mark as not completed'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'occurrenceDone:solo@$today:false');
    });
  });

  group('the Calendar', () {
    testWidgets('a day block shows the path above the title; the label has it all', (tester) async {
      final w = world([occ('pd', 'Partial derivatives')]);
      await pump(tester, w, 'Calendar');
      await tester.tap(find.byKey(ValueKey('month-cell-$today')));
      await tester.pumpAndSettle();
      final path = find.byWidgetPredicate((x) => x.key is ValueKey && '${(x.key as ValueKey).value}'.startsWith('block-path-'));
      expect(path, findsOneWidget);
      expect(tester.widget<Text>(path).data, 'Learn machine learning / Gradient descent / Several variables');
      expect(find.bySemanticsLabel(RegExp(r'^Learn machine learning / Gradient descent / Several variables / Partial derivatives, ')),
          findsOneWidget);
      // the block's bar has the level-1 colour, not the task's own (2)
      final ctx = tester.element(path);
      final bar = tester.widget<DecoratedBox>(find
          .ancestor(of: path, matching: find.byWidgetPredicate(
              (x) => x is DecoratedBox && x.decoration is BoxDecoration && (x.decoration as BoxDecoration).border is Border))
          .first);
      final left = ((bar.decoration as BoxDecoration).border! as Border).left.color;
      expect(left, itemPalette[5].on(Theme.of(ctx).brightness));
    });

    testWidgets('the sheet of a block shows the task item with its path', (tester) async {
      final w = world([occ('gd', 'Gradient descent')]);
      await pump(tester, w, 'Calendar');
      await tester.tap(find.byKey(ValueKey('month-cell-$today')));
      await tester.pumpAndSettle();
      final block = find.byWidgetPredicate((x) => x.key is ValueKey && '${(x.key as ValueKey).value}'.startsWith('chip-'));
      await tester.tap(block.first);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(find.byKey(const ValueKey('path-gd'))).data, 'Learn machine learning');
    });
  });

  group('colour of a subtask', () {
    testWidgets('the Overview row has the level-1 colour and no Colour entry in its menu', (tester) async {
      final w = world(const []);
      await pump(tester, w, 'Overview');
      final ctx = tester.element(find.text('Gradient descent'));
      // The row's colour is the start border of its frame.
      Color? barOf(String title) {
        final box = tester.widget<DecoratedBox>(find
            .ancestor(of: find.text(title), matching: find.byWidgetPredicate(
                (x) => x is DecoratedBox && x.decoration is BoxDecoration && (x.decoration as BoxDecoration).border is BorderDirectional))
            .first);
        return ((box.decoration as BoxDecoration).border! as BorderDirectional).start.color;
      }
      expect(barOf('Gradient descent'), itemColorOf(ctx, 5));
      expect(barOf('Partial derivatives'), itemColorOf(ctx, 5), reason: 'its own colour 2 is not shown');
      expect(barOf('Call the bank'), itemColorOf(ctx, 3));
      await tester.tap(find.byTooltip('Actions for Gradient descent'));
      await tester.pumpAndSettle();
      expect(find.text('Colour…'), findsNothing);
    });

    testWidgets('a level-1 task keeps its Colour entry', (tester) async {
      await pump(tester, world(const []), 'Overview');
      await tester.tap(find.byTooltip('Actions for Learn machine learning'));
      await tester.pumpAndSettle();
      expect(find.text('Colour…'), findsOneWidget);
    });

    testWidgets('a subtask\'s page says whose colour it has; a tap opens that task', (tester) async {
      final w = world(const []);
      await pump(tester, w, 'Overview');
      await tester.tap(find.text('Several variables'));
      await tester.pumpAndSettle();
      expect(find.text('Same as Learn machine learning'), findsOneWidget);
      await tester.tap(find.byKey(const Key('task-page-colour')));
      await tester.pumpAndSettle();
      expect(find.text('Learn machine learning'), findsWidgets);
      expect(find.text('Same as Learn machine learning'), findsNothing);
    });
  });

  testWidgets('Settings: the switch saves the choice', (tester) async {
    final w = world(const []);
    await pump(tester, w, 'Settings');
    final sw = find.byKey(const Key('complete-button'));
    await tester.scrollUntilVisible(sw, 200, scrollable: find.byType(Scrollable).first);
    expect(tester.widget<SwitchListTile>(sw).value, isTrue);
    await tester.tap(sw);
    await tester.pumpAndSettle();
    expect(w.look.completeButton, isFalse);
  });
}
