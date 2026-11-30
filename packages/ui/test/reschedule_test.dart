// P06d: the wall-clock shift behind dragging a block (pure).
import 'package:application/application.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/calendar_reschedule.dart';

final d = LocalDate(2026, 11, 12);
SchedulePointInput at(LocalDate day, int h, int m, [String zone = 'Europe/Berlin']) =>
    SchedulePointInput.at(day, TimeOfDayValue(h, m), zone);

void main() {
  group('shiftOf', () {
    test('the days and the minutes in all', () {
      expect(shiftOf(fromDay: d, fromMinute: 14 * 60, toDay: d, toMinute: 16 * 60), const Shift(days: 0, minutes: 120));
      expect(shiftOf(fromDay: d, fromMinute: 14 * 60, toDay: d.addDays(1), toMinute: 13 * 60 + 45),
          const Shift(days: 1, minutes: 1440 - 15));
      expect(shiftOf(fromDay: d, fromMinute: 0, toDay: d.addDays(-2), toMinute: 600), const Shift(days: -2, minutes: -2880 + 600));
      expect(shiftOf(fromDay: d, fromMinute: 600, toDay: d, toMinute: 600).isNone, isTrue);
    });
  });

  group('shiftPoint', () {
    test('a timed point moves by the minutes and keeps its zone', () {
      expect(shiftPoint(at(d, 9, 30), const Shift(days: 0, minutes: 90)), at(d, 11, 0));
      expect(shiftPoint(at(d, 9, 30), const Shift(days: 0, minutes: -30)), at(d, 9, 0));
    });

    test('over midnight, forward and back, and by several days', () {
      expect(shiftPoint(at(d, 23, 0), const Shift(days: 0, minutes: 120)), at(d.addDays(1), 1, 0));
      expect(shiftPoint(at(d, 1, 0), const Shift(days: 0, minutes: -120)), at(d.addDays(-1), 23, 0));
      expect(shiftPoint(at(d, 9, 0), const Shift(days: 3, minutes: 3 * 1440 + 60)), at(d.addDays(3), 10, 0));
      expect(shiftPoint(at(d, 0, 0), const Shift(days: 0, minutes: -1)), at(d.addDays(-1), 23, 59));
      expect(shiftPoint(at(d, 12, 0), const Shift(days: 0, minutes: 1440)), at(d.addDays(1), 12, 0));
    });

    test('a date-only point moves by the days only', () {
      expect(shiftPoint(SchedulePointInput.date(d), const Shift(days: 2, minutes: 2 * 1440 + 90)), SchedulePointInput.date(d.addDays(2)));
      expect(shiftPoint(SchedulePointInput.date(d), const Shift(days: 0, minutes: 120)), SchedulePointInput.date(d));
    });
  });

  group('shiftSchedule and shiftEvent', () {
    test('a schedule: start, end and deadline move; the repeat stays', () {
      const repeat = RepeatInput(frequency: RepeatFrequency.weekly, interval: 2);
      final s = TaskScheduleInput(
          start: at(d, 9, 0), end: at(d, 10, 0), deadline: SchedulePointInput.date(d.addDays(3)), repeat: repeat);
      final moved = shiftSchedule(s, const Shift(days: 1, minutes: 1440 + 30));
      expect(moved.start, at(d.addDays(1), 9, 30));
      expect(moved.end, at(d.addDays(1), 10, 30));
      expect(moved.deadline, SchedulePointInput.date(d.addDays(4)));
      expect(moved.repeat, same(repeat));
      expect(shiftSchedule(const TaskScheduleInput(), const Shift(days: 1, minutes: 1440)).start, isNull);
    });

    test('an event: its other fields are kept', () {
      final e = EventInput(
          title: 'Class', start: at(d, 9, 0), end: at(d, 10, 0), location: 'Room 3', calendarId: 'c', listId: 'l');
      final moved = shiftEvent(e, const Shift(days: 0, minutes: 60));
      expect((moved.title, moved.location, moved.calendarId, moved.listId), ('Class', 'Room 3', 'c', 'l'));
      expect((moved.start, moved.end), (at(d, 10, 0), at(d, 11, 0)));
    });
  });
}
