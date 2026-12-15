// UX27: the add sheet on a phone with the keyboard up: the title can be
// seen and typed in; the buttons at the bottom never cover it.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_world.dart';

FakeWorld world() => FakeWorld(tasks: {'A': []}, profiles: [profile('A', 'Guest')], activeId: 'A');

/// A phone: [height] tall, a status bar and a gesture bar, and a keyboard
/// of [keyboard] up.
Future<void> pumpPhone(WidgetTester tester, FakeWorld w, {double height = 740, double keyboard = 0, double textScale = 1}) async {
  tester.view.physicalSize = Size(360, height);
  tester.view.devicePixelRatio = 1;
  tester.view.padding = const FakeViewPadding(top: 24, bottom: 24);
  tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 24);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

/// The keyboard comes up (as on a phone: the inset, and the bottom padding
/// it covers goes).
Future<void> keyboardUp(WidgetTester tester, double keyboard) async {
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  tester.view.padding = const FakeViewPadding(top: 24);
  await tester.pumpAndSettle();
}

Future<void> openAdd(WidgetTester tester, String which) async {
  await tester.tap(find.byKey(const Key('add-menu')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(which)));
  await tester.pumpAndSettle();
}

void check(WidgetTester tester, String title, String save) {
  expect(tester.takeException(), isNull);
  final field = find.byKey(Key(title));
  expect(field.hitTestable(), findsOneWidget, reason: 'the title can be tapped');
  final t = tester.getRect(field);
  final bar = tester.getRect(find.byKey(const Key('add-full-page')));
  expect(t.bottom, lessThanOrEqualTo(bar.top), reason: 'the buttons are under the title, not over it');
  final screen = tester.view.physicalSize.height - tester.view.viewInsets.bottom;
  expect(tester.getRect(find.byKey(Key(save))).bottom, lessThanOrEqualTo(screen), reason: 'Add above the keyboard');
  expect(t.top, greaterThanOrEqualTo(24), reason: 'under the status bar');
}

void main() {
  for (final (height, keyboard, scale) in [(740.0, 300.0, 1.0), (640.0, 320.0, 1.0), (740.0, 330.0, 1.3), (600.0, 330.0, 1.3)]) {
    testWidgets('a $height-high phone, a $keyboard keyboard, text ×$scale: the title shows over the buttons', (tester) async {
      final w = world();
      await pumpPhone(tester, w, height: height, textScale: scale);
      await openAdd(tester, 'add-task');
      await keyboardUp(tester, keyboard);
      check(tester, 'add-title', 'add-save');
      await tester.enterText(find.byKey(const Key('add-title')), 'Buy milk');
      await tester.pumpAndSettle();
      expect(find.text('Buy milk'), findsOneWidget);
      await tester.tap(find.text('Event'));
      await tester.pumpAndSettle();
      check(tester, 'event-title', 'event-save');
    });
  }
}
