// UX14 (ADR-0130): Saturday's and Sunday's colours in the calendars, and the
// Timeline's day headers' colour (Settings > Calendar), for every screen.
import 'package:application/application.dart' show DayColours;
import 'package:flutter/material.dart';
import 'package:foundation/foundation.dart' show Weekday;

/// The days' colours chosen, for what is under it (set at the app's root).
class DayColoursScope extends InheritedWidget {
  const DayColoursScope({super.key, required this.colours, required super.child});
  final DayColours colours;

  static DayColours of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DayColoursScope>()?.colours ?? const DayColours();

  @override
  bool updateShouldNotify(DayColoursScope old) => old.colours != colours;
}

/// [weekday]'s colour (Saturday's or Sunday's), or null (the theme's).
Color? weekdayColourOf(BuildContext context, Weekday weekday) {
  final v = DayColoursScope.of(context).of(weekday);
  return v == null ? null : Color(v);
}

/// A Timeline day header's colour: its weekday's (Saturday, Sunday), else
/// today's (the theme's primary), else the one chosen for the headers.
Color? dayHeaderColourOf(BuildContext context, Weekday weekday, {required bool today}) {
  final day = weekdayColourOf(context, weekday);
  if (day != null) return day;
  if (today) return Theme.of(context).colorScheme.primary;
  final v = DayColoursScope.of(context).dayHeader;
  return v == null ? null : Color(v);
}
