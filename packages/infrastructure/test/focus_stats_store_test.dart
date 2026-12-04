// UX2 (ADR-0109): focus statistics on a real profile store.
//   counted   a session ended and counted is in the statistics, with the time
//             focused without its pauses; one ended without counting, or
//             cancelled, is not; a running one is not
//   tasks     by task and without a task; a task trashed still has its title;
//             a task deleted for good is "gone"; a task's own view
//   live      the streams send again when a session is counted, and when a
//             task is renamed
//   days      the day of a session is the day it started on this device
import 'dart:async';
import 'dart:io';
import 'package:application/application.dart';
import 'package:drift/drift.dart' show Value;
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';
import 'fake_auth.dart';
import 'profile_harness.dart';

void main() {
  late Directory base;
  late ProfileDirectory dir;
  late TestHost host;
  late FixedClock clock;
  final t0 = Instant(DateTime.utc(2026, 12, 4, 8));
  final today = LocalDate(2026, 12, 4);
  void advance(Duration d) => clock.value = Instant(clock.value.utc.add(d));

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_focus_stats_');
    dir = await openDirectory(base, MemoryKeys());
    host = TestHost(dir);
    await host.openActive();
    clock = FixedClock(t0);
  });
  tearDown(() async {
    await host.close();
    await dir.close();
    if (base.existsSync()) base.deleteSync(recursive: true);
  });

  DriftCommandGateway gateway() => DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
  DriftFocusService focus() => DriftFocusService(host.db, gateway(), clock: clock);
  // Days in UTC, so the test does not depend on the machine's zone.
  DriftFocusQueries queries() => DriftFocusQueries(host.db, dayOf: (utc) => LocalDate(utc.year, utc.month, utc.day));
  Services svc() => Services(host, FakeAuthGateway());

  String idOf(CommandResult r) {
    expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
    return (r as CommandOk).entityId;
  }

  /// A stopwatch of [minutes] on [task], with a pause of [pausedMinutes].
  Future<void> session(String? task, int minutes, {bool count = true, int pausedMinutes = 0}) async {
    final id = idOf(await focus().start(mode: FocusSessionMode.stopwatch, taskId: task));
    advance(Duration(minutes: minutes));
    if (pausedMinutes > 0) {
      idOf(await focus().pause(id));
      advance(Duration(minutes: pausedMinutes));
      idOf(await focus().resume(id));
    }
    idOf(await focus().end(id, count: count));
    advance(const Duration(minutes: 5));
  }

  test('a counted session is in the statistics, without its pauses; not counted, cancelled or running is not', () async {
    final report = idOf(await svc().tasks.create('Write the report'));
    await session(report, 25, pausedMinutes: 10);
    await session(report, 30, count: false);
    final c = idOf(await focus().start(mode: FocusSessionMode.stopwatch, taskId: report));
    advance(const Duration(minutes: 3));
    idOf(await focus().cancel(c));
    idOf(await focus().start(mode: FocusSessionMode.stopwatch, taskId: report)); // still running
    final s = await queries().watchStats(today).first;
    expect(s.all, const FocusTotal(sessions: 1, focused: Duration(minutes: 25)));
    expect(s.today, s.all);
    expect(s.byTask.single.title, 'Write the report');
    expect(s.days.last.total.focused, const Duration(minutes: 25));
  });

  test('by task and without a task; a trashed task keeps its title; a task deleted for good is gone', () async {
    final a = idOf(await svc().tasks.create('Study'));
    final b = idOf(await svc().tasks.create('Old work'));
    final c = idOf(await svc().tasks.create('Wiped'));
    await session(a, 50);
    await session(null, 20);
    await session(b, 15);
    await session(c, 10);
    idOf(await svc().tasks.trash(b));
    idOf(await svc().tasks.trash(c));
    idOf(await DriftShelfService(host.db, gateway()).purge(ShelfKind.task, c));
    final s = await queries().watchStats(today).first;
    expect([for (final t in s.byTask) (t.title, t.gone, t.total.focused.inMinutes)], [
      ('Study', false, 50),
      (null, false, 20),
      ('Old work', false, 15),
      (null, true, 10),
    ]);
    expect(s.all.sessions, 4);
  });

  test('only records of focus sessions count, and not those in the trash', () async {
    final a = idOf(await svc().tasks.create('Study'));
    await session(a, 25);
    final counted = await host.db.select(host.db.executionRecords).getSingle();
    // work recorded by hand (no session), and a session record in the trash
    await host.db.into(host.db.executionRecords).insert(counted.copyWith(id: 'manual', sessionId: const Value(null)).toCompanion(false));
    await host.db
        .into(host.db.executionRecords)
        .insert(counted.copyWith(id: 'session:old', sessionId: const Value('old'), deletedAt: Value(DateTime.utc(2026, 12, 4, 12))).toCompanion(false));
    final s = await queries().watchStats(today).first;
    expect(s.all, const FocusTotal(sessions: 1, focused: Duration(minutes: 25)));
    expect((await queries().watchTaskFocus(a).first).total.sessions, 1);
  });

  test('a task\'s own view: its sessions only, the newest first', () async {
    final a = idOf(await svc().tasks.create('Study'));
    final b = idOf(await svc().tasks.create('Other'));
    await session(a, 25);
    await session(b, 40);
    await session(a, 35);
    final v = await queries().watchTaskFocus(a).first;
    expect(v.total, const FocusTotal(sessions: 2, focused: Duration(minutes: 60)));
    expect([for (final e in v.recent) e.focused.inMinutes], [35, 25]);
    expect((v.firstDay, v.lastDay), (today, today));
    expect((await queries().watchTaskFocus('nope').first).total.sessions, 0);
  });

  test('the streams send again when a session is counted and when a task is renamed', () async {
    final a = idOf(await svc().tasks.create('Study'));
    final stats = <FocusStatsView>[];
    final task = <TaskFocusView>[];
    final s1 = queries().watchStats(today).listen(stats.add);
    final s2 = queries().watchTaskFocus(a).listen(task.add);
    addTearDown(s1.cancel);
    addTearDown(s2.cancel);
    Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 150));
    await settle();
    expect(stats.last.all.sessions, 0);
    expect(task.last.total.sessions, 0);
    await session(a, 25);
    await settle();
    expect(stats.last.all.sessions, 1);
    expect(task.last.total.focused, const Duration(minutes: 25));
    idOf(await svc().tasks.rename(a, 'Study maths'));
    await settle();
    expect(stats.last.byTask.single.title, 'Study maths');
  });

  test('the day of a session is the day it started on this device', () async {
    clock = FixedClock(Instant(DateTime.utc(2026, 12, 3, 23, 50)));
    final a = idOf(await svc().tasks.create('Late work'));
    await session(a, 30); // 23:50 to 00:20 UTC
    final utc = await queries().watchStats(today).first;
    expect(utc.days[utc.days.length - 2].total.focused, const Duration(minutes: 30), reason: 'the 3rd, in UTC');
    expect(utc.today.sessions, 0);
    // In a zone 7 hours ahead the same session started on the 4th.
    final ahead = DriftFocusQueries(host.db, dayOf: (u) {
      final l = u.add(const Duration(hours: 7));
      return LocalDate(l.year, l.month, l.day);
    });
    expect((await ahead.watchStats(today).first).today.sessions, 1);
  });
}
