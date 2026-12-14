// UX26 (ADR-0142): the navigation's destinations in the order chosen on this
// device, without the hidden ones. The drawer and the rail both follow it.
// Settings is always shown (it is where the menu is arranged again).
import 'package:application/application.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// The key of each destination, by its branch (the router's order).
const navKeys = [
  'overview', 'timeline', 'calendar', 'documents', 'assistant', 'habits', 'goals', 'focus', 'archive', 'trash', 'settings',
];

/// The branch of Settings: never hidden.
final settingsBranch = navKeys.indexOf('settings');

/// Every destination's branch in the order of [layout]: those it names
/// first, the others after in the app's order.
List<int> navOrderOf(NavLayout layout) {
  final out = <int>[];
  for (final k in layout.order) {
    final b = navKeys.indexOf(k);
    if (b >= 0 && !out.contains(b)) out.add(b);
  }
  for (var b = 0; b < navKeys.length; b++) {
    if (!out.contains(b)) out.add(b);
  }
  return out;
}

/// Whether [branch] is hidden by [layout] (Settings never is).
bool navHidden(NavLayout layout, int branch) => branch != settingsBranch && layout.hidden.contains(navKeys[branch]);

/// The branches the navigation shows, in order.
List<int> navBranchesOf(NavLayout layout) => [for (final b in navOrderOf(layout)) if (!navHidden(layout, b)) b];

/// [layout] with the destination at [from] (of [navOrderOf]) moved to [to]
/// (its place once moved, as a reorderable list's onReorderItem gives it).
NavLayout navMoved(NavLayout layout, int from, int to) {
  final order = navOrderOf(layout);
  final b = order.removeAt(from);
  order.insert(to.clamp(0, order.length), b);
  return NavLayout(order: [for (final x in order) navKeys[x]], hidden: layout.hidden);
}

/// [layout] with [branch] shown or hidden.
NavLayout navShown(NavLayout layout, int branch, bool shown) {
  final hidden = {...layout.hidden};
  shown ? hidden.remove(navKeys[branch]) : hidden.add(navKeys[branch]);
  return NavLayout(order: layout.order, hidden: hidden);
}

SettingsService? _settings(Ref ref) {
  try {
    return ref.watch(settingsServiceProvider);
  } on UnimplementedError {
    return null;
  }
}

/// This device's arrangement of the navigation (the app's own until read).
final navLayoutProvider = StateNotifierProvider<DeviceChoice<NavLayout>, NavLayout>((ref) {
  final s = _settings(ref);
  return DeviceChoice(const NavLayout(), s?.navLayout, s?.setNavLayout);
});
