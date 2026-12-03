// P06b W6: the Archive and the Trash, faked. Calls are recorded in [calls].
import 'dart:async';
import 'package:application/application.dart';
import 'package:foundation/foundation.dart';

class FakeShelf implements ShelfService, ShelfQueries {
  FakeShelf(this.calls);
  final List<String> calls;
  final _changes = StreamController<void>.broadcast();

  /// Tells the screens that something changed elsewhere (an item trashed, a
  /// sync), as the store does (P06j).
  void changed() => _changes.add(null);

  final archivedList = <ShelfEntry>[];
  final trashedList = <ShelfEntry>[];

  /// What is inside an entry, by the id of the entry (P06i).
  final inside = <String, List<ShelfEntry>>{};
  CommandResult? failure;

  CommandResult _ok(String id) => failure ?? CommandOk(id, const Version(2), const []);

  @override
  Future<List<ShelfEntry>> archived() async => [...archivedList];
  @override
  Future<List<ShelfEntry>> trashed() async => [...trashedList];

  @override
  Stream<List<ShelfEntry>> watchArchived() async* {
    yield [...archivedList];
    yield* _changes.stream.map((_) => [...archivedList]);
  }

  @override
  Stream<List<ShelfEntry>> watchTrashed() async* {
    yield [...trashedList];
    yield* _changes.stream.map((_) => [...trashedList]);
  }

  @override
  Future<List<ShelfEntry>> contentsOf(ShelfKind kind, String id, {required bool trash}) async {
    calls.add('shelf.contents:${trash ? 'trash' : 'archive'}:${kind.name}:$id');
    return [...?inside[id]];
  }

  @override
  Future<CommandResult> archive(ShelfKind kind, String id) async {
    calls.add('shelf.archive:${kind.name}:$id');
    return _ok(id);
  }

  @override
  Future<CommandResult> unarchive(ShelfKind kind, String id) async {
    calls.add('shelf.unarchive:${kind.name}:$id');
    archivedList.removeWhere((e) => e.id == id);
    if (failure == null) {
      for (final l in inside.values) {
        l.removeWhere((e) => e.id == id);
      }
    }
    changed();
    return _ok(id);
  }

  @override
  Future<CommandResult> restore(ShelfKind kind, String id) async {
    calls.add('shelf.restore:${kind.name}:$id');
    trashedList.removeWhere((e) => e.id == id);
    if (failure == null) {
      for (final l in inside.values) {
        l.removeWhere((e) => e.id == id);
      }
    }
    changed();
    return _ok(id);
  }

  @override
  Future<CommandResult> purge(ShelfKind kind, String id) async {
    calls.add('shelf.purge:${kind.name}:$id');
    trashedList.removeWhere((e) => e.id == id);
    changed();
    return _ok(id);
  }

  @override
  Future<int> emptyTrash() async {
    calls.add('shelf.empty');
    final n = trashedList.length;
    trashedList.clear();
    changed();
    return n;
  }

  @override
  Future<int> purgeOlderThan(int days, {Instant? now}) async {
    calls.add('shelf.expire:$days');
    return 0;
  }
}
