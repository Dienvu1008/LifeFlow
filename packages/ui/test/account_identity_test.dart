// AUTH3 (ADR-0113): the signed-in account's name, email and picture in the
// drawer header, on the rail and in the profile list; initials without one.
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

import 'fake_world.dart' as fake;

final png = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0, 0, 0, 0]);

ProfileView signedIn({String? name = 'An Nguyen', String? email = 'an@example.com', Uint8List? avatar}) =>
    ProfileView(
        id: 'B',
        displayName: '',
        isActive: true,
        isBound: true,
        provider: 'google',
        accountName: name,
        email: email,
        avatar: avatar);

Future<void> pumpShell(WidgetTester tester, {required double width, required ProfileView profile}) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    home: AdaptiveScaffold(
      selectedIndex: 0,
      onSelected: (_) {},
      profile: profile,
      body: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(leading: shellMenuButton(context), title: const Text('Tab')),
          body: const Center(child: Text('content')),
        ),
      ),
    ),
  ));
}

Future<Finder> openDrawer(WidgetTester tester, ProfileView p) async {
  await pumpShell(tester, width: 400, profile: p);
  await tester.tap(find.byKey(const Key('nav-menu')));
  await tester.pumpAndSettle();
  return find.byKey(const Key('drawer-profile'));
}

CircleAvatar avatarIn(WidgetTester tester, Finder f) =>
    tester.widget<CircleAvatar>(find.descendant(of: f, matching: find.byType(CircleAvatar)));

void main() {
  testWidgets('the drawer header: the account name, its email under it, then the provider', (tester) async {
    final header = await openDrawer(tester, signedIn());
    final name = find.descendant(of: header, matching: find.text('An Nguyen'));
    final email = find.descendant(of: header, matching: find.text('an@example.com'));
    final status = find.descendant(of: header, matching: find.text('Signed in with Google'));
    expect(name, findsOneWidget);
    expect(email, findsOneWidget);
    expect(status, findsOneWidget);
    expect(tester.getTopLeft(email).dy, greaterThan(tester.getTopLeft(name).dy));
    expect(tester.getTopLeft(status).dy, greaterThan(tester.getTopLeft(email).dy));
    // the screen reader hears the email too
    expect(tester.getSemantics(header).label, contains('an@example.com'));
    // no picture: the initials
    expect(avatarIn(tester, header).foregroundImage, isNull);
    expect(find.descendant(of: header, matching: find.text('AN')), findsOneWidget);
  });

  testWidgets('the drawer header shows the picture, sized for the circle, the initials behind it', (tester) async {
    final header = await openDrawer(tester, signedIn(avatar: png));
    final a = avatarIn(tester, header);
    expect(a.foregroundImage, isA<ResizeImage>());
    expect((a.foregroundImage! as ResizeImage).width, 64);
    expect(((a.foregroundImage! as ResizeImage).imageProvider as MemoryImage).bytes, png);
    expect(a.onForegroundImageError, isNotNull, reason: 'a broken picture falls back to the initials');
    expect(find.descendant(of: header, matching: find.text('AN')), findsOneWidget);
  });

  testWidgets('no account name: the profile name; no email: no email line', (tester) async {
    final header = await openDrawer(
        tester,
        const ProfileView(
            id: 'B', displayName: 'Work', isActive: true, isBound: true, provider: 'microsoft'));
    expect(find.descendant(of: header, matching: find.text('Work')), findsOneWidget);
    expect(find.byKey(const Key('drawer-email')), findsNothing);
    expect(find.descendant(of: header, matching: find.text('Signed in with Microsoft')), findsOneWidget);
  });

  testWidgets('the rail shows the picture and names the account in its tooltip', (tester) async {
    await pumpShell(tester, width: 1000, profile: signedIn(avatar: png));
    final rail = find.byKey(const Key('rail-profile'));
    final a = avatarIn(tester, rail);
    expect(a.foregroundImage, isA<ResizeImage>());
    expect((a.foregroundImage! as ResizeImage).width, 40);
    final tip = tester.widget<Tooltip>(find.ancestor(of: rail, matching: find.byType(Tooltip)).first);
    expect(tip.message, contains('An Nguyen'));
    expect(tip.message, contains('an@example.com'));
  });

  test('the name shown: the account name for a bound profile, else the profile name', () {
    expect(signedIn().shownName, 'An Nguyen');
    expect(signedIn(name: '  ').shownName, '');
    const guest = ProfileView(id: 'A', displayName: 'Guest', isActive: true, isBound: false, accountName: 'Old');
    expect(guest.shownName, 'Guest');
  });

  testWidgets('the profile list: the account name, the email and the picture', (tester) async {
    final w = fake.FakeWorld(
      tasks: {'A': [], 'B': []},
      profiles: [
        fake.profile('A', 'Guest'),
        fake.profile('B', '', bound: true, provider: 'github', accountName: 'Dien Vu', email: 'dien@example.com', avatar: png),
      ],
      activeId: 'A',
    );
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(w.dispose);
    await tester.pumpWidget(fake.appWith(w));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('rail-profile')));
    await tester.pumpAndSettle();
    final tile = find.byKey(const ValueKey('profile-B'));
    expect(find.descendant(of: tile, matching: find.text('Dien Vu')), findsOneWidget);
    expect(find.descendant(of: tile, matching: find.text('dien@example.com · Signed in with GitHub')), findsOneWidget);
    expect(avatarIn(tester, tile).foregroundImage, isA<ResizeImage>());
  });
}
