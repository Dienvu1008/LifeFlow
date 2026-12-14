// UX5 (ADR-0116): a task's and an event's place (name, details, map point
// from a pasted link or two numbers, a short link read on request), the map,
// web links, and documents linked from the item's page.
import 'dart:convert';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/ui.dart';

import 'fake_world.dart';
import 'nav.dart';

const googleLink =
    'https://www.google.com/maps/place/Building+D/@21.03,105.85,17z/data=!3m1!4b1!4m6!3m5!1s0x0:0x0!8m2!3d21.0285!4d105.8542';

FakeWorld world({List<TaskView>? tasks}) => FakeWorld(
      tasks: {'A': tasks ?? [task('t', 'English class')]},
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

Future<List<Uri>> pumpApp(WidgetTester tester, FakeWorld w,
    {Future<Uri?> Function(Uri)? resolver, bool opens = true, double width = 1000}) async {
  final opened = <Uri>[];
  tester.view.physicalSize = Size(width, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w, extra: [
    linkOpenerProvider.overrideWithValue((u) async {
      opened.add(u);
      return opens;
    }),
    shortLinkResolverProvider.overrideWithValue(resolver),
  ]));
  await tester.pumpAndSettle();
  return opened;
}

Future<void> openTask(WidgetTester tester, String title) async {
  await tester.tap(find.text(title));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
}

Future<void> type(WidgetTester tester, String key, String text) async {
  await tester.enterText(find.byKey(Key(key)), text);
  await tester.pump();
}

void main() {
  group('a task\'s place', () {
    testWidgets('name, details and a pasted map link; saved; shown; the map opens', (tester) async {
      final w = world();
      final opened = await pumpApp(tester, w);
      await openTask(tester, 'English class');
      expect(find.text('Location'), findsOneWidget);
      await tapKey(tester, 'place-tile');
      await type(tester, 'place-name', 'Building D');
      await type(tester, 'place-detail', 'room 505');
      await type(tester, 'place-point', googleLink);
      expect(find.text('On the map at 21.0285, 105.8542'), findsOneWidget);
      await tapKey(tester, 'place-save');
      expect(w.calls.last, 'place:t:${jsonEncode({'name': 'Building D', 'detail': 'room 505', 'lat': 21.0285, 'lng': 105.8542})}');
      expect(find.text('Building D'), findsOneWidget);
      expect(find.text('room 505\n21.0285, 105.8542'), findsOneWidget);
      await tapKey(tester, 'place-open-map');
      expect(opened.single.toString(), 'https://www.google.com/maps/search/?api=1&query=21.0285%2C105.8542');
    });

    testWidgets('text that gives no map point: said, and Save waits', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openTask(tester, 'English class');
      await tapKey(tester, 'place-tile');
      await type(tester, 'place-point', 'near the lake');
      expect(find.byKey(const Key('place-not-found')), findsOneWidget);
      expect(tester.widget<FilledButton>(find.byKey(const Key('place-save'))).onPressed, isNull);
      await type(tester, 'place-point', '21.0285 N, 105.8542 E');
      expect(find.text('On the map at 21.0285, 105.8542'), findsOneWidget);
      expect(tester.widget<FilledButton>(find.byKey(const Key('place-save'))).onPressed, isNotNull);
    });

    testWidgets('a short map link is read only when asked', (tester) async {
      final w = world();
      final asked = <Uri>[];
      await pumpApp(tester, w, resolver: (u) async {
        asked.add(u);
        return Uri.parse(googleLink);
      });
      await openTask(tester, 'English class');
      await tapKey(tester, 'place-tile');
      await type(tester, 'place-name', 'Building D');
      await type(tester, 'place-point', 'https://maps.app.goo.gl/AbCd123');
      expect(asked, isEmpty, reason: 'nothing is sent before the person asks');
      await tapKey(tester, 'place-read-short');
      expect(asked.single.toString(), 'https://maps.app.goo.gl/AbCd123');
      expect(find.text('On the map at 21.0285, 105.8542'), findsOneWidget);
      await tapKey(tester, 'place-save');
      expect(w.calls.last, contains('"lat":21.0285'));
    });

    testWidgets('a short link that cannot be read says what to do', (tester) async {
      await pumpApp(tester, world(), resolver: (u) async => null);
      await openTask(tester, 'English class');
      await tapKey(tester, 'place-tile');
      await type(tester, 'place-point', 'https://maps.app.goo.gl/AbCd123');
      await tapKey(tester, 'place-read-short');
      expect(find.text('This short link could not be read. Open it in the browser and copy the full address.'), findsOneWidget);
    });

    testWidgets('removed from its dialog; a name alone opens a map search', (tester) async {
      final w = world(tasks: [
        TaskView(
            id: 't',
            title: 'English class',
            status: 'todo',
            parentId: null,
            createdAt: DateTime(2026),
            place: const PlaceInput(name: 'Building D')),
      ]);
      final opened = await pumpApp(tester, w);
      await openTask(tester, 'English class');
      await tapKey(tester, 'place-open-map');
      expect(opened.single.queryParameters['query'], 'Building D');
      await tapKey(tester, 'place-tile');
      await tapKey(tester, 'place-remove');
      expect(w.calls.last, 'place:t:-');
      expect(find.text('Add a location'), findsOneWidget);
    });
  });

  group('a task\'s links', () {
    testWidgets('added (https added to a bare address), opened, changed, removed', (tester) async {
      final w = world();
      final opened = await pumpApp(tester, w);
      await openTask(tester, 'English class');
      await tapKey(tester, 'link-add');
      await type(tester, 'link-url', 'javascript:alert(1)');
      await tapKey(tester, 'link-save');
      expect(find.text('Enter a web address, such as https://example.com.'), findsOneWidget);
      await type(tester, 'link-url', 'lms.example.edu/course/42');
      await type(tester, 'link-title', 'Course');
      await tapKey(tester, 'link-save');
      expect(w.calls.last, 'links:t:Course=https://lms.example.edu/course/42');
      expect(find.text('Course'), findsOneWidget);
      await tapKey(tester, 'link-0');
      expect(opened.single.toString(), 'https://lms.example.edu/course/42');

      await tester.tap(find.byTooltip('Actions for Course'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Change the link'));
      await tester.pumpAndSettle();
      await type(tester, 'link-title', '');
      await tapKey(tester, 'link-save');
      expect(w.calls.last, 'links:t:https://lms.example.edu/course/42');

      await tester.tap(find.byTooltip('Actions for https://lms.example.edu/course/42'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove the link'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'links:t:');
    });

    testWidgets('a link that cannot open says so', (tester) async {
      final w = world(tasks: [
        TaskView(
            id: 't',
            title: 'English class',
            status: 'todo',
            parentId: null,
            createdAt: DateTime(2026),
            links: const [LinkInput('https://a.example')]),
      ]);
      await pumpApp(tester, w, opens: false);
      await openTask(tester, 'English class');
      await tapKey(tester, 'link-0');
      expect(find.text('This could not be opened.'), findsOneWidget);
    });
  });

  testWidgets('documents are linked and unlinked from the task\'s page', (tester) async {
    final w = world();
    final doc = w.documents.put('Grammar notes');
    await pumpApp(tester, w);
    await openTask(tester, 'English class');
    await tapKey(tester, 'item-doc-link');
    await tester.tap(find.text('Grammar notes').last);
    await tester.pumpAndSettle();
    expect(w.calls.last, 'doc.link:$doc:task:t');
    expect(find.byKey(ValueKey('item-doc-$doc')), findsOneWidget);
    await tapKey(tester, 'item-doc-unlink-$doc');
    expect(w.calls.last, 'doc.unlink:$doc:task:t');
    expect(find.byKey(ValueKey('item-doc-$doc')), findsNothing);
  });

  group('an event', () {
    Future<void> newEvent(WidgetTester tester) async {
      await goToTab(tester, 'Calendar');
      await newEventFromSlot(tester);
    }

    testWidgets('the editor saves its place and links; the map opens from it', (tester) async {
      final w = world();
      final opened = await pumpApp(tester, w);
      await newEvent(tester);
      // UX23: added from the sheet, the rest on its full page.
      await type(tester, 'event-title', 'Lecture');
      await tapKey(tester, 'add-full-page');
      await type(tester, 'event-location', 'Building E');
      await type(tester, 'place-detail', 'room 404');
      await type(tester, 'place-point', '21.03, 105.85');
      await tapKey(tester, 'event-open-map');
      expect(opened.single.queryParameters['query'], '21.03,105.85');
      await tapKey(tester, 'link-add');
      await type(tester, 'link-url', 'https://slides.example.com/1');
      await tapKey(tester, 'link-save');
      await tapKey(tester, 'event-save');
      final saved = w.calendar.events.values.single.input;
      expect(saved.effectivePlace, const PlaceInput(name: 'Building E', detail: 'room 404', latitude: 21.03, longitude: 105.85));
      expect(saved.location, 'Building E');
      expect(saved.links, [const LinkInput('https://slides.example.com/1')]);
    });

    testWidgets('an unreadable map point stops the save with a message', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await newEvent(tester);
      await type(tester, 'event-title', 'Lecture');
      await type(tester, 'place-point', 'somewhere');
      await tapKey(tester, 'event-save');
      expect(w.calendar.events, isEmpty);
      expect(find.text('No map point in this text. Paste a map link or two numbers.'), findsWidgets);
    });
  });

  testWidgets('a Timeline task item shows its place and opens the map from its menu', (tester) async {
    final w = world(tasks: [
      TaskView(
          id: 't',
          title: 'English class',
          status: 'todo',
          parentId: null,
          createdAt: DateTime(2026),
          place: const PlaceInput(name: 'Building D', detail: 'room 505', latitude: 21, longitude: 105)),
    ]);
    w.calendar.range = CalendarRange(events: const [], tasks: [
      AgendaItem(
          taskId: 't',
          title: 'English class',
          originalDate: testToday,
          start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
          isRepeating: false,
          isDone: false),
    ], conflicts: const []);
    final opened = await pumpApp(tester, w);
    await goToTab(tester, 'Timeline');
    expect(find.descendant(of: find.byKey(const ValueKey('place-t')), matching: find.text('Building D · room 505')),
        findsOneWidget);
    await tester.tap(find.byTooltip('Actions for English class'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('menu-open-map')));
    await tester.pumpAndSettle();
    expect(opened.single.queryParameters['query'], '21.0,105.0');
  });

  testWidgets('a Calendar event item shows its place; its menu opens the map', (tester) async {
    final w = world();
    w.calendar.range = CalendarRange(events: [
      EventItem(
        eventId: 'e',
        title: 'Lecture',
        originalDate: testToday,
        start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
        end: SchedulePointInput.at(testToday, TimeOfDayValue(10, 0), testZone),
        location: 'Building E',
        place: const PlaceInput(name: 'Building E', detail: 'room 404', latitude: 21.03, longitude: 105.85),
        isRepeating: false,
      ),
    ], tasks: const [], conflicts: const []);
    final opened = await pumpApp(tester, w);
    await goToTab(tester, 'Calendar');
    await tester.tap(find.byKey(ValueKey('month-cell-$testToday')));
    await tester.pumpAndSettle();
    await tester.tap(find.byWidgetPredicate((x) => x.key is ValueKey && '${(x.key as ValueKey).value}'.startsWith('chip-')).first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Building E · room 404'), findsOneWidget);
    await tester.tap(find.byTooltip('Actions for Lecture'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('event-menu-open-map')));
    await tester.pumpAndSettle();
    expect(opened.single.queryParameters['query'], '21.03,105.85');
  });

  test('short links have no reader unless the app gives one', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(shortLinkResolverProvider), isNull);
  });
}
