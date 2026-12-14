// UX25 (ADR-0141): a document pinned to a span of one day. The same check
// for a command's payload and for a row read from a file, so a file cannot
// put into the store what no command could write.
import 'package:foundation/foundation.dart';
import 'package:time_kernel/time_kernel.dart' as tk;

/// The longest pin id a command takes.
const maxPinIdLength = 64;

/// Why a pin's [day], [startTime], [endTime] and [zone] cannot be written,
/// or null: a date, two times of that day, the end after the start, and a
/// known zone.
String? pinSpanError(Object? day, Object? startTime, Object? endTime, Object? zone) {
  if (day is! String || startTime is! String || endTime is! String || zone is! String) {
    return 'a pin needs a day, a start, an end and a time zone';
  }
  try {
    LocalDate.parse(day);
  } on Object {
    return 'a pin has an unreadable day';
  }
  final TimeOfDayValue from, to;
  try {
    from = TimeOfDayValue.parse(startTime);
    to = TimeOfDayValue.parse(endTime);
  } on Object {
    return 'a pin has an unreadable time';
  }
  if (to.minuteOfDay <= from.minuteOfDay) return 'a pin ends after it starts, on the same day';
  if (!tk.TimeZones.isKnown(zone)) return 'unknown time zone';
  return null;
}

/// The pin rows of a file (their documents are checked as references): an id and a span as [pinSpanError]
/// takes; or why not.
String? pinRowsError(Iterable<Map<String, dynamic>> rows) {
  for (final r in rows) {
    final id = r['id'];
    if (id is! String || id.isEmpty || id.length > maxPinIdLength) return 'a document pin has no valid id';
    final why = pinSpanError(r['day'], r['startTime'], r['endTime'], r['zone']);
    if (why != null) return why;
  }
  return null;
}
