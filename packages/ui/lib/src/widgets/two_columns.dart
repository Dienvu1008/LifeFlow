// WS4b (ADR-0127): a page in two columns when its pane is wide enough: what
// it is on the left, what goes with it (when, where, links, files,
// documents) on the right; one column, at the readable width, otherwise.
import 'package:flutter/material.dart';

import 'readable_width.dart';

/// Two columns from this width of the pane.
const twoColumnsMinWidth = 1080.0;

/// The widest two columns get together.
const twoColumnsMaxWidth = 1240.0;

/// [main] and [side] side by side in a wide pane, each scrolling on its own;
/// one after the other in a single list otherwise. The two groups keep
/// their state when the pane changes between the two (a note being typed).
class TwoColumns extends StatefulWidget {
  const TwoColumns({super.key, required this.main, required this.side, this.padding = const EdgeInsets.only(bottom: 32)});
  final List<Widget> main;
  final List<Widget> side;
  final EdgeInsets padding;

  @override
  State<TwoColumns> createState() => _TwoColumnsState();
}

class _TwoColumnsState extends State<TwoColumns> {
  final _main = GlobalKey();
  final _side = GlobalKey();

  Widget _column(GlobalKey key, List<Widget> children) =>
      Column(key: key, crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: children);

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final wide = box.maxWidth >= twoColumnsMinWidth;
        if (!wide) {
          return ReadableWidth(
            child: ListView(padding: widget.padding, children: [_column(_main, widget.main), _column(_side, widget.side)]),
          );
        }
        final theme = Theme.of(context);
        return ReadableWidth(
          maxWidth: twoColumnsMaxWidth,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              flex: 3,
              child: SingleChildScrollView(
                key: const Key('two-columns-main'),
                padding: widget.padding,
                child: _column(_main, widget.main),
              ),
            ),
            VerticalDivider(width: 1, color: theme.dividerColor),
            Expanded(
              flex: 2,
              child: SingleChildScrollView(
                key: const Key('two-columns-side'),
                padding: widget.padding,
                child: _column(_side, widget.side),
              ),
            ),
          ]),
        );
      });
}
