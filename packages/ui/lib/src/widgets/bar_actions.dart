// UX1 (ADR-0108): an app bar that gives its room to the title first. The title
// (the date a Calendar view shows, the month of the Timeline) takes the width
// it needs; the buttons that follow take what is left, in a fixed order of
// priority, and the ones that do not fit move into the options menu. A pair
// (previous and next) shows whole or not at all, never one of the two.
import 'package:flutter/material.dart';
import 'options_menu.dart';

/// One button of the bar, and what it is called in the options menu when there
/// is no room for it.
class BarAction {
  const BarAction({
    required this.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.selectedIcon,
    this.selected = false,
  });

  final Key key;

  /// The tooltip of the button and the text of its menu entry.
  final String label;
  final IconData icon;
  final IconData? selectedIcon;
  final bool selected;
  final VoidCallback onPressed;
}

/// Buttons that go together: they show all, or they go into the menu all.
/// Lower [priority] shows first; the order of the groups in the list is the
/// order on the bar.
class BarGroup {
  const BarGroup(this.actions, {required this.priority});

  final List<BarAction> actions;
  final int priority;
}

/// The width a button takes on the bar.
const barActionWidth = 48.0;

/// Which of [groups] fit in [room] pixels: groups are taken in the order of
/// their priority, each whole, and one that does not fit is left out together
/// with all those of a lower priority (so a more important button never goes
/// into the menu while a less important one stays on the bar). Returns, for
/// each group in the list, whether it shows.
List<bool> fitGroups(double room, List<BarGroup> groups) {
  final byPriority = [...groups]..sort((a, b) => a.priority.compareTo(b.priority));
  final shown = <BarGroup>{};
  var left = room;
  for (final g in byPriority) {
    final need = g.actions.length * barActionWidth;
    if (need > left) break;
    shown.add(g);
    left -= need;
  }
  return [for (final g in groups) shown.contains(g)];
}

/// The width of [text] on one line, in the style of an app bar title.
double measureBarTitle(BuildContext context, String text, {TextStyle? style}) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style ?? AppBarTheme.of(context).titleTextStyle ?? Theme.of(context).textTheme.titleLarge),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();
  return painter.width.ceilToDouble();
}

/// The content of an app bar's `title` slot when the bar is to be shared with
/// the buttons: the [title] on the left, then the buttons of the [groups] that
/// fit, then the options menu, which also holds those that did not. Set the
/// bar's `titleSpacing` to 0 (this widget keeps the theme's spacing on the
/// left, and lets the menu sit at the edge like the other screens').
class BarTitleActions extends StatelessWidget {
  const BarTitleActions({
    super.key,
    required this.title,
    required this.titleWidth,
    required this.groups,
    this.options = const [],
    this.optionsTooltip,
  });

  /// The title as it is drawn; it ellipsizes if even alone it does not fit.
  final Widget title;

  /// The width the title needs (see [measureBarTitle]).
  final double titleWidth;
  final List<BarGroup> groups;

  /// The menu's own entries, after the buttons that did not fit.
  final List<MenuOption> options;
  final String? optionsTooltip;

  /// A little air between the title and the first button.
  static const gap = 8.0;

  @override
  Widget build(BuildContext context) {
    final start = AppBarTheme.of(context).titleSpacing ?? NavigationToolbar.kMiddleSpacing;
    return LayoutBuilder(builder: (context, c) {
      final room = c.maxWidth - start - titleWidth - gap - barActionWidth; // the menu is always there
      final shown = fitGroups(room, groups);
      final moved = <MenuOption>[
        for (final (i, g) in groups.indexed)
          if (!shown[i])
            for (final a in g.actions) MenuOption(label: a.label, icon: a.selected ? (a.selectedIcon ?? a.icon) : a.icon, onSelected: a.onPressed),
      ];
      return Row(children: [
        SizedBox(width: start),
        // The title takes all the width the buttons leave, from the left.
        Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: title)),
        for (final (i, g) in groups.indexed)
          if (shown[i])
            for (final a in g.actions)
              SizedBox(
                width: barActionWidth,
                child: IconButton(
                  key: a.key,
                  tooltip: a.label,
                  isSelected: a.selected,
                  icon: Icon(a.icon),
                  selectedIcon: a.selectedIcon == null ? null : Icon(a.selectedIcon),
                  onPressed: a.onPressed,
                ),
              ),
        OptionsMenu(tooltip: optionsTooltip, options: [...moved, ...options]),
      ]);
    });
  }
}
