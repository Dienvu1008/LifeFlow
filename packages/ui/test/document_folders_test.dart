// UX28 (ADR-0144): folders of documents, one level, as the Overview's lists.
//   rows     folders with their documents (one step in), then "Not in a
//            folder" and the documents in none; a folded folder hides them
//   drop     a document into a folder (its top part: before it; the rest:
//            into it, first); before, into and after a document, the
//            sideways move choosing the level; a folder among folders
//   list     one flat list: drag a document into a folder, a folder above
//            another; fold a folder (kept); the + makes a folder; a folder's
//            menu adds in it, renames, trashes (with Undo); a document's
//            menu moves it to a folder
//   grid     folders as cards first; a card opens its documents; Back and
//            the up row leave it; a new document there goes in it
import 'package:application/application.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/document_rows.dart';
import 'package:ui/src/overview_tree.dart' show DropZone;

import 'documents_flow_test.dart' show openDocuments, pumpApp, tapKey, world;
import 'fake_world.dart' show FakeWorld;

DocumentNodeView n(String id, {String? parent, String? folder}) =>
    DocumentNodeView(id: id, title: id, parentId: parent, orderKey: '', folderId: folder);
DocumentFolderView f(String id) => DocumentFolderView(id: id, title: id, orderKey: '');

/// Work: A (A1), B · Study: C · none: D (D1)
final tree = [
  n('A', folder: 'Work'), n('A1', parent: 'A'), n('B', folder: 'Work'), n('C', folder: 'Study'), n('D'), n('D1', parent: 'D'),
];
final folders = [f('Work'), f('Study')];

void main() {
  group('the rows and the drop', () {
    final ix = DocIndex(tree, folders);

    test('folders with their documents one step in, then those in none; a folded folder hides its own', () {
      final rows = documentRows(ix, const {});
      expect([for (final r in rows) (r.id, r.indent)], [
        ('Work', 0), ('A', 1), ('A1', 2), ('B', 1), ('Study', 0), ('C', 1), ('', 0), ('D', 0), ('D1', 1),
      ]);
      expect((rows.first as DocFolderRow).count, 3);
      expect([for (final r in documentRows(ix, const {'Work', 'D'})) r.id], ['Work', 'Study', 'C', '', 'D']);
      expect([for (final r in documentRows(DocIndex([n('X')], const []), const {})) r.id], ['X'], reason: 'no folders: no header');
    });

    DocPlan? drop(String dragged, String target, DropZone z, {int shift = 0, Set<String> collapsed = const {}}) {
      final rows = documentRows(ix, collapsed);
      return resolveDocDrop(ix, rows, dragged, rows.indexWhere((r) => r.id == target), z, shift);
    }

    test('a document on a folder: into it, first; above it: at the end of the folder before; on "Not in a folder": in none', () {
      expect(drop('D', 'Study', DropZone.into), const MoveDocPlan('D', folderId: 'Study'));
      expect(drop('D', 'Study', DropZone.before), const MoveDocPlan('D', folderId: 'Work', afterId: 'B'));
      expect(drop('D', 'Work', DropZone.before), isNull, reason: 'no folder before the first');
      expect(drop('A', '', DropZone.into), const MoveDocPlan('A'));
      expect(drop('A1', 'Work', DropZone.into), const MoveDocPlan('A1', folderId: 'Work'), reason: 'out of A, first in Work');
    });

    test('on a document: before, into, after; sideways it chooses the level; never under itself', () {
      expect(drop('D', 'B', DropZone.before), const MoveDocPlan('D', folderId: 'Work', afterId: 'A'));
      expect(drop('D', 'C', DropZone.into), const MoveDocPlan('D', parentId: 'C'));
      expect(drop('D', 'C', DropZone.after), const MoveDocPlan('D', folderId: 'Study', afterId: 'C'));
      expect(drop('D', 'C', DropZone.after, shift: 1), const MoveDocPlan('D', parentId: 'C'), reason: 'right: under it');
      expect(drop('D', 'A', DropZone.after), const MoveDocPlan('D', parentId: 'A'), reason: 'open: its first subdocument');
      expect(drop('D', 'A1', DropZone.after), const MoveDocPlan('D', parentId: 'A', afterId: 'A1'));
      expect(drop('D', 'A1', DropZone.after, shift: -1), const MoveDocPlan('D', folderId: 'Work', afterId: 'A'),
          reason: 'left: out to the top of the folder, after A');
      expect(drop('C', 'D1', DropZone.after, shift: -3), const MoveDocPlan('C', afterId: 'D'), reason: 'no further than the top');
      expect(drop('D', 'D1', DropZone.into), isNull, reason: 'under itself');
      expect(drop('B', 'A1', DropZone.after, shift: -1), isNull, reason: 'where it is already');
    });

    test('a folder among folders; anywhere in a folder: after it; nothing that changes nothing', () {
      expect(drop('Study', 'Work', DropZone.before), const MoveFolderPlan('Study', null));
      expect(drop('Work', 'C', DropZone.after), const MoveFolderPlan('Work', 'Study'));
      expect(drop('Work', 'D', DropZone.before), const MoveFolderPlan('Work', 'Study'));
      expect(drop('Work', 'Work', DropZone.into), isNull);
      expect(drop('Study', 'B', DropZone.after), isNull, reason: 'after Work already');
      expect(folderUp(ix, 'Study'), const MoveFolderPlan('Study', null));
      expect(folderUp(ix, 'Work'), isNull);
      expect(folderDown(ix, 'Work'), const MoveFolderPlan('Work', 'Study'));
      expect(folderDown(ix, 'Study'), isNull);
    });

    test('left no further than the next row; up and down among three folders', () {
      // P: X (X1, X2) · Q
      final small = DocIndex([n('X', folder: 'P'), n('X1', parent: 'X'), n('X2', parent: 'X'), n('Y', folder: 'P')], [f('P'), f('Q'), f('R')]);
      final rows = documentRows(small, const {});
      expect(resolveDocDrop(small, rows, 'Y', rows.indexWhere((r) => r.id == 'X1'), DropZone.after, -1),
          const MoveDocPlan('Y', parentId: 'X', afterId: 'X1'), reason: 'X2 is below: it stays under X');
      expect(folderUp(small, 'R'), const MoveFolderPlan('R', 'P'));
      expect(folderDown(small, 'P'), const MoveFolderPlan('P', 'Q'));
    });

    test('the drop line: at the level it lands', () {
      expect(landingIndent(ix, const MoveDocPlan('D', folderId: 'Work')), 1);
      expect(landingIndent(ix, const MoveDocPlan('D', parentId: 'A')), 2);
      expect(landingIndent(ix, const MoveDocPlan('C')), 0);
      expect(landingIndent(ix, const MoveFolderPlan('Work', null)), 0);
    });
  });

  group('the list', () {
    late Map<String, String> ids;

    Future<FakeWorld> setUp(WidgetTester tester) async {
      final w = world();
      final work = w.documents.putFolder('Work', colorIndex: 2);
      final study = w.documents.putFolder('Study');
      final a = w.documents.put('Plan', folderId: work);
      final b = w.documents.put('Notes');
      ids = {'work': work, 'study': study, 'a': a, 'b': b};
      await pumpApp(tester, w);
      await openDocuments(tester);
      return w;
    }

    List<String> order(WidgetTester tester) => [
          for (final t in tester.widgetList<ListTile>(find.descendant(of: find.byKey(const Key('doc-tree')), matching: find.byType(ListTile))))
            switch (t.title) {
              final Semantics s => ((s.child! as Text).data!),
              final Text x => x.data!,
              _ => '?',
            }
        ];

    Future<void> drag(WidgetTester tester, String fromKey, String toKey, double fraction) async {
      final from = tester.getCenter(find.byKey(ValueKey(fromKey)));
      final rect = tester.getRect(find.byKey(ValueKey(toKey)));
      final to = Offset(from.dx, rect.top + rect.height * fraction);
      final g = await tester.startGesture(from);
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 100));
      await g.moveTo(Offset.lerp(from, to, 0.5)!);
      await tester.pump();
      await g.moveTo(to);
      await tester.pump();
      await g.up();
      await tester.pumpAndSettle();
    }

    testWidgets('folders first with their documents, then "Not in a folder"; a folder folds, and stays so', (tester) async {
      final w = await setUp(tester);
      expect(order(tester), ['Work', 'Plan', 'Study', 'Notes']);
      expect(find.byKey(const Key('doc-loose-header')), findsOneWidget);
      expect(find.descendant(of: find.byKey(ValueKey('doc-folder-${ids['work']}')), matching: find.text('1 document')), findsOneWidget);
      await tapKey(tester, 'doc-toggle-${ids['work']}');
      expect(order(tester), ['Work', 'Study', 'Notes']);
      expect(w.calls.last, 'setCollapsed:${ids['work']}');
    });

    testWidgets('a document dragged into a folder; a folder dragged above another', (tester) async {
      final w = await setUp(tester);
      await drag(tester, 'doc-${ids['b']}', 'doc-slot-${ids['study']}', 0.7);
      expect(w.calls, contains('doc.move:${ids['b']}:null:in=${ids['study']}'));
      expect(order(tester), ['Work', 'Plan', 'Study', 'Notes']);
      expect(find.byKey(const Key('doc-loose-header')), findsNothing, reason: 'none left outside a folder');
      await drag(tester, 'doc-folder-${ids['study']}', 'doc-slot-${ids['work']}', 0.1);
      expect(w.calls, contains('doc.folder.move:${ids['study']}:null'));
      expect(order(tester), ['Study', 'Notes', 'Work', 'Plan']);
    });

    testWidgets('the +: a new folder; its menu: a new document in it, rename, to the trash with Undo', (tester) async {
      final w = await setUp(tester);
      await tester.tap(find.byKey(const Key('docs-fab')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('fab-new-folder')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Reading');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'doc.folder.create:Reading');
      expect(order(tester).take(3), ['Work', 'Plan', 'Study']);
      expect(order(tester), contains('Reading'));

      Future<void> menu(String entry) async {
        await tapKey(tester, 'doc-folder-menu-${ids['study']}');
        await tester.tap(find.text(entry).last);
        await tester.pumpAndSettle();
      }

      await menu('New document');
      await tester.enterText(find.byType(TextField).last, 'Chapter 1');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.create:Chapter 1:null:in=${ids['study']}'));
      await tester.pageBack();
      await tester.pumpAndSettle();
      await menu('Rename');
      await tester.enterText(find.byType(TextField).last, 'Courses');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'doc.folder.rename:${ids['study']}:Courses');
      await tapKey(tester, 'doc-folder-menu-${ids['study']}');
      await tester.tap(find.text('Move to trash').last);
      await tester.pumpAndSettle();
      expect(w.calls.last, 'doc.folder.trash:${ids['study']}');
      expect(order(tester), isNot(contains('Chapter 1')), reason: 'its documents went with it');
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'doc.folder.restore:${ids['study']}');
      expect(order(tester), contains('Chapter 1'));
    });

    testWidgets('a document\'s menu: Move to folder…, the one it is in ticked', (tester) async {
      final w = await setUp(tester);
      await tapKey(tester, 'doc-menu-${ids['a']}');
      await tester.tap(find.text('Move to folder…').last);
      await tester.pumpAndSettle();
      final current = tester.widget<SimpleDialogOption>(find.byKey(ValueKey('doc-move-folder-${ids['work']}')));
      expect(current.onPressed, isNull, reason: 'it is there already');
      await tester.tap(find.byKey(const ValueKey('doc-move-folder-none')));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.move:${ids['a']}:null'));
      expect(w.calls, contains('doc.after:${ids['a']}:${ids['b']}'), reason: 'at the end');
    });
  });

  group('the grid', () {
    testWidgets('folders as cards first; a card opens its documents; the up row and Back leave it; added there, it goes in it',
        (tester) async {
      final w = world();
      final work = w.documents.putFolder('Work');
      w.documents.put('Plan', folderId: work);
      w.documents.put('Notes');
      await pumpApp(tester, w);
      await openDocuments(tester);
      await tester.tap(find.byKey(const Key('docs-layout')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('docs-layout-grid')));
      await tester.pumpAndSettle();
      final grid = find.byKey(const Key('doc-grid'));
      expect(find.descendant(of: grid, matching: find.text('Work')), findsOneWidget);
      expect(find.descendant(of: grid, matching: find.text('Notes')), findsOneWidget);
      expect(find.descendant(of: grid, matching: find.text('Plan')), findsNothing, reason: 'in its folder');
      expect(tester.getTopLeft(find.byKey(ValueKey('doc-folder-card-$work'))).dx,
          lessThan(tester.getTopLeft(find.text('Notes')).dx), reason: 'the folder first');
      await tester.tap(find.byKey(ValueKey('doc-folder-open-$work')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('docs-grid-up')), findsOneWidget);
      expect(find.descendant(of: grid, matching: find.text('Plan')), findsOneWidget);
      expect(find.descendant(of: grid, matching: find.text('Notes')), findsNothing);
      expect(find.byKey(ValueKey('doc-folder-card-$work')), findsNothing, reason: 'no folder cards inside a folder');
      await tester.tap(find.byKey(const Key('docs-fab')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('fab-new-document')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Budget');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.create:Budget:null:in=$work'));
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(of: find.byKey(const Key('docs-grid-up')), matching: find.byIcon(Icons.arrow_back)));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('docs-grid-up')), findsNothing);
      await tester.tap(find.byKey(ValueKey('doc-folder-open-$work')));
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('docs-grid-up')), findsNothing, reason: 'Back left the folder');
      expect(find.byKey(ValueKey('doc-folder-card-$work')), findsOneWidget, reason: 'still on Documents');
    });
  });
}
