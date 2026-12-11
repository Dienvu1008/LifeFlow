// UX13 (ADR-0129): items in cards. A list is a large card that holds its
// items' cards; a level-1 task and its subtasks share one card; an event is
// a card of its own. The Overview is a list of rows (each can be dragged),
// so a card is drawn in pieces: each row draws its part of the card (the
// top's corners on its first row, the bottom's on its last).
//
// Two styles (Settings > Appearance): a bar of the item's colour at the
// card's side on a plain card (the default), or the card filled with a tone
// of its colour, its text and icons in the tone made to be read on it.
import 'package:application/application.dart' show AppearanceSettings, CardStyle;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart' show appearanceProvider;

/// The style chosen (the side bar until the settings are read).
CardStyle cardStyleOf(WidgetRef ref) =>
    (ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings()).cardStyle;

/// A filled card's colours for an item of [colour]: a container tone of it,
/// and the tone that reads on it (Material's tonal pair, made for contrast).
/// Without a colour: the theme's neutral container.
({Color background, Color foreground}) filledTones(BuildContext context, Color? colour) {
  final theme = Theme.of(context);
  if (colour == null) return (background: theme.colorScheme.surfaceContainerHighest, foreground: theme.colorScheme.onSurface);
  final s = ColorScheme.fromSeed(seedColor: colour, brightness: theme.brightness);
  return (background: s.primaryContainer, foreground: s.onPrimaryContainer);
}

/// A list's large card: a lighter tone (its items' cards stand out on it).
Color listCardColour(BuildContext context, Color? colour, CardStyle style) {
  final theme = Theme.of(context);
  if (style == CardStyle.filled && colour != null) {
    return ColorScheme.fromSeed(seedColor: colour, brightness: theme.brightness).surfaceContainer;
  }
  return theme.colorScheme.surfaceContainerLow;
}

/// The radius of a card's corners.
const cardRadius = 12.0;

/// The width of a card's colour bar.
const cardBarWidth = 4.0;

/// One row's part of a card: rounded on top when [first], at the bottom when
/// [last]; the colour bar at its side ([bar]); [foreground] given, the text
/// and icons inside take it.
class CardPiece extends StatelessWidget {
  const CardPiece({
    super.key,
    required this.first,
    required this.last,
    required this.background,
    required this.child,
    this.bar,
    this.foreground,
    this.margin = EdgeInsets.zero,
  });
  final bool first;
  final bool last;
  final Color background;
  final Color? bar;
  final Color? foreground;
  final EdgeInsetsGeometry margin;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const r = Radius.circular(cardRadius);
    final radius = BorderRadius.vertical(top: first ? r : Radius.zero, bottom: last ? r : Radius.zero);
    Widget content = child;
    final fg = foreground;
    if (fg != null) {
      // The tone that reads on the card, for what the card holds.
      final theme = Theme.of(context);
      content = Theme(
        data: theme.copyWith(
          // Secondary lines (a path, a schedule) in a softer form of it.
          colorScheme: theme.colorScheme.copyWith(onSurfaceVariant: fg.withValues(alpha: 0.78)),
          iconTheme: theme.iconTheme.copyWith(color: fg),
          listTileTheme: theme.listTileTheme.copyWith(textColor: fg, iconColor: fg),
        ),
        child: DefaultTextStyle.merge(style: TextStyle(color: fg), child: IconTheme.merge(data: IconThemeData(color: fg), child: content)),
      );
    }
    return Padding(
      padding: margin,
      // A Material, so that a row's ink and its ListTile show on the card.
      child: Material(
        key: const ValueKey('card-piece'),
        color: background,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          // The bar is laid over the card's side: the card is as tall as what
          // it holds (no intrinsic measuring, UX12).
          child: Stack(children: [
            Padding(padding: EdgeInsetsDirectional.only(start: bar == null ? 0 : cardBarWidth), child: content),
            if (bar != null)
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                width: cardBarWidth,
                child: ColoredBox(key: const ValueKey('card-bar'), color: bar!),
              ),
          ]),
        ),
      ),
    );
  }
}

/// An item's card (a level-1 task with its subtasks, an event, a time in the
/// Timeline) in [style], for an item of [colour] (null: none).
class ItemCardPiece extends StatelessWidget {
  const ItemCardPiece({
    super.key,
    required this.style,
    required this.colour,
    required this.child,
    this.first = true,
    this.last = true,
    this.margin = EdgeInsets.zero,
  });
  final CardStyle style;
  final Color? colour;
  final bool first;
  final bool last;
  final EdgeInsetsGeometry margin;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (style == CardStyle.filled) {
      final t = filledTones(context, colour);
      return CardPiece(first: first, last: last, background: t.background, foreground: t.foreground, margin: margin, child: child);
    }
    return CardPiece(
      first: first,
      last: last,
      background: theme.colorScheme.surfaceContainerHighest,
      bar: colour ?? theme.colorScheme.outlineVariant,
      margin: margin,
      child: child,
    );
  }
}
