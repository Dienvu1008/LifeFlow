// UX13 (ADR-0129): items in cards. A list is a large card holding its
// items' cards; a level-1 task and its subtasks share a card; an event has
// its own; in the Timeline each time is a card. Two styles: a side bar
// (default) or filled with a tone of the colour, its text readable on it.
// The Overview's complete box follows the shared setting.
import 'dart:math' as math;

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/overview_tree.dart';
import 'package:ui/src/theme/lifeflow_theme.dart';
import 'package:ui/src/widgets/item_card.dart';
import 'fake_world.dart';
import 'nav.dart';

FakeWorld world({CardStyle style = CardStyle.sideBar, bool box = true}) {
  final w = FakeWorld(
    tasks: {
      'A': [
        task('W1', 'Plan', list: 'Work', color: 2),
        task('W1a', 'Draft', parent: 'W1'),
        task('A', 'Call mum'),
      ],
    },
    profiles: [profile('A', 'Guest')],
    activeId: 'A',
  );
  w.overview.lists.addAll(const [
    TaskListView(id: 'Work', title: 'Work', colorIndex: 4, orderKey: ''),
    TaskListView(id: 'Home', title: 'Home', orderKey: ''),
  ]);
  w.overview.events.addAll(const [
    OverviewEventView(id: 'WE', title: 'Standup', listId: 'Work', colorIndex: 6, orderKey: ''),
  ]);
  w.overview.order.addAll(['W1', 'W1a', 'WE', 'A']);
  w.look = AppearanceSettings(cardStyle: style, completeButton: box);
  return w;
}

Future<FakeWorld> pump(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  return w;
}

ItemCardPiece itemCardOf(WidgetTester tester, String title) =>
    tester.widget<ItemCardPiece>(find.ancestor(of: find.text(title), matching: find.byType(ItemCardPiece)).first);

/// The list's large card around [title] (the outer piece, not the item's).
CardPiece listCardOf(WidgetTester tester, String title) =>
    tester.widget<CardPiece>(find.ancestor(of: find.text(title), matching: find.byType(CardPiece)).last);

double contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  test('where each row is in the cards', () {
    TaskView t(String id, {String? parent, String? list}) => task(id, id, parent: parent, list: list);
    final ix = OverviewIndex(
      lists: const [
        TaskListView(id: 'L', title: 'L', orderKey: 'a'),
        TaskListView(id: 'E', title: 'Empty', orderKey: 'b'),
      ],
      tasks: [t('a', list: 'L'), t('a1', parent: 'a'), t('a2', parent: 'a'), t('b', list: 'L'), t('x'), t('y'), t('y1', parent: 'y')],
      events: const [],
    );
    final rows = overviewRows(ix, const {});
    final places = cardPlaces(rows);
    final by = {for (final (i, r) in rows.indexed) r.id: places[i]};
    expect(by['L'], const CardPlace(inList: true, listFirst: true));
    expect(by['a'], const CardPlace(inList: true, itemFirst: true));
    expect(by['a1'], const CardPlace(inList: true, depth: 1));
    expect(by['a2'], const CardPlace(inList: true, itemLast: true, depth: 1));
    expect(by['b'], const CardPlace(inList: true, listLast: true, itemFirst: true, itemLast: true));
    expect(by['E'], const CardPlace(inList: true, listFirst: true, listLast: true), reason: 'an empty list: its card alone');
    expect(by['x'], const CardPlace(inList: false, itemFirst: true, itemLast: true));
    expect(by['y'], const CardPlace(inList: false, itemFirst: true));
    expect(by['y1'], const CardPlace(inList: false, itemLast: true, depth: 1));
  });

  testWidgets('the Overview: a list\'s card holds its items\' cards; a task and its subtask share one', (tester) async {
    await pump(tester, world());
    final ctx = tester.element(find.text('Plan'));
    final plan = itemCardOf(tester, 'Plan'), draft = itemCardOf(tester, 'Draft');
    expect((plan.first, plan.last), (true, false));
    expect((draft.first, draft.last), (false, true), reason: 'the same card, its bottom');
    expect(draft.colour, itemColorOf(ctx, 2), reason: 'the level-1 task\'s colour');
    expect(itemCardOf(tester, 'Standup').colour, itemColorOf(ctx, 6));
    expect((itemCardOf(tester, 'Standup').first, itemCardOf(tester, 'Standup').last), (true, true));
    // The list's large card is around its header and its items.
    expect(listCardOf(tester, 'Plan').background, listCardOf(tester, 'Work').background);
    expect(listCardOf(tester, 'Work').first, isTrue);
    expect(listCardOf(tester, 'Work').bar, itemColorOf(ctx, 4));
    // A task in no list: its own card, not in a list's.
    expect(find.ancestor(of: find.text('Call mum'), matching: find.byType(CardPiece)), findsOneWidget);
    // The subtask is indented inside the card, the card itself is not.
    Finder pieceOf(String title) => find.ancestor(of: find.text(title), matching: find.byKey(const ValueKey('card-piece'))).first;
    expect(tester.getTopLeft(pieceOf('Draft')).dx, tester.getTopLeft(pieceOf('Plan')).dx);
    expect(tester.getTopLeft(find.text('Draft')).dx, greaterThan(tester.getTopLeft(find.text('Plan')).dx));
  });

  testWidgets('side bar (the default): a bar of the colour on a plain card; neutral without a colour', (tester) async {
    await pump(tester, world());
    final ctx = tester.element(find.text('Plan'));
    final bars = tester.widgetList<ColoredBox>(find.byKey(const ValueKey('card-bar'))).map((b) => b.color).toList();
    expect(bars, contains(itemColorOf(ctx, 2)));
    final mum = find.ancestor(of: find.text('Call mum'), matching: find.byType(CardPiece));
    expect(tester.widget<CardPiece>(mum).bar, Theme.of(ctx).colorScheme.outlineVariant);
    expect(tester.widget<CardPiece>(mum).background, Theme.of(ctx).colorScheme.surfaceContainerHighest);
  });

  testWidgets('filled: the card in a tone of the colour, its title in the tone that reads on it', (tester) async {
    await pump(tester, world(style: CardStyle.filled));
    final ctx = tester.element(find.text('Plan'));
    final piece = tester.widget<CardPiece>(find.ancestor(of: find.text('Plan'), matching: find.byType(CardPiece)).first);
    final tones = filledTones(ctx, itemColorOf(ctx, 2));
    expect(piece.background, tones.background);
    expect(piece.bar, isNull);
    final title = tester.renderObject<RenderParagraph>(find.text('Plan')).text.style?.color;
    expect(title, tones.foreground);
    // A secondary line (the schedule, a path) in a softer form of it.
    expect(Theme.of(tester.element(find.text('Plan'))).colorScheme.onSurfaceVariant, tones.foreground.withValues(alpha: 0.78));
    expect(find.byKey(const ValueKey('card-bar')), findsNothing);
  });

  for (final b in Brightness.values) {
    testWidgets('filled cards read well in every colour of the palette ($b)', (tester) async {
      late BuildContext ctx;
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData(brightness: b),
        home: Builder(builder: (c) {
          ctx = c;
          return const SizedBox();
        }),
      ));
      for (var i = 0; i < itemPalette.length; i++) {
        final t = filledTones(ctx, itemColorOf(ctx, i));
        expect(contrast(t.background, t.foreground), greaterThanOrEqualTo(4.5), reason: 'colour $i');
      }
      // The text's tone is the colour's own (not one grey for all).
      expect(filledTones(ctx, itemColorOf(ctx, 0)).foreground, isNot(filledTones(ctx, itemColorOf(ctx, 5)).foreground));
      final none = filledTones(ctx, null);
      expect(contrast(none.background, none.foreground), greaterThanOrEqualTo(4.5));
    });
  }

  testWidgets('the Timeline: each time a card of its colour', (tester) async {
    final w = world();
    w.calendar.range = CalendarRange(events: const [], tasks: [
      AgendaItem(
          taskId: 'W1',
          title: 'Plan',
          originalDate: testToday,
          start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
          isRepeating: false,
          isDone: false),
    ], conflicts: const []);
    await pump(tester, w);
    await goToTab(tester, 'Timeline');
    final ctx = tester.element(find.text('Plan').last);
    final card = tester.widget<ItemCardPiece>(find.ancestor(of: find.text('Plan').last, matching: find.byType(ItemCardPiece)));
    expect(card.colour, itemColorOf(ctx, 2));
    expect((card.first, card.last), (true, true));
  });

  testWidgets('Settings > Appearance: the card style is chosen and kept', (tester) async {
    final w = await pump(tester, world());
    await goToTab(tester, 'Settings');
    await tester.tap(find.descendant(of: find.byKey(const Key('card-style')), matching: find.text('Filled')));
    await tester.pumpAndSettle();
    expect(w.look.cardStyle, CardStyle.filled);
  });

  testWidgets('the Overview\'s box hidden by the shared setting: the menu marks a task completed', (tester) async {
    final w = await pump(tester, world(box: false));
    expect(find.bySemanticsLabel('Complete Call mum'), findsNothing);
    await tester.tap(find.byTooltip('Actions for Call mum'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark as completed'));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'complete:A:false');
  });

  testWidgets('the box shown (the default): no menu entry for it', (tester) async {
    await pump(tester, world());
    expect(find.bySemanticsLabel('Complete Call mum'), findsOneWidget);
    await tester.tap(find.byTooltip('Actions for Call mum'));
    await tester.pumpAndSettle();
    expect(find.text('Mark as completed'), findsNothing);
  });
}
