// WS4 (ADR-0126): on a wide pane, lists, forms and pages stay no wider than
// a readable width, in the middle (as in Notion); the margins on each side
// still scroll what is in the middle.
import 'package:flutter/gestures.dart' show GestureBinding, PointerScrollEvent, PointerSignalEvent;
import 'package:flutter/material.dart';

/// The widest a list, a form or a page gets.
const readableWidth = 840.0;

/// The widest a document's text gets.
const readingWidth = 760.0;

/// [child] no wider than [maxWidth], in the middle of what it is given. The
/// tree is the same at every width (what is typed or scrolled stays when the
/// pane is resized). A mouse wheel over the margins scrolls [child]'s list.
class ReadableWidth extends StatefulWidget {
  const ReadableWidth({super.key, this.maxWidth = readableWidth, required this.child});
  final double maxWidth;
  final Widget child;

  @override
  State<ReadableWidth> createState() => _ReadableWidthState();
}

class _ReadableWidthState extends State<ReadableWidth> {
  final _content = GlobalKey();

  /// The first list that scrolls up and down in the content.
  ScrollableState? _list() {
    ScrollableState? found;
    void visit(Element e) {
      if (found != null) return;
      if (e is StatefulElement && e.state is ScrollableState) {
        final s = e.state as ScrollableState;
        if (s.position.axis == Axis.vertical) {
          found = s;
          return;
        }
      }
      e.visitChildren(visit);
    }

    _content.currentContext?.visitChildElements(visit);
    return found;
  }

  void _onSignal(PointerSignalEvent e) {
    if (e is! PointerScrollEvent) return;
    final list = _list();
    if (list == null) return;
    // Over the content its own list registered first, and wins: this one
    // only scrolls from a margin.
    GestureBinding.instance.pointerSignalResolver.register(e, (_) => list.position.pointerScroll(e.scrollDelta.dy));
  }

  @override
  Widget build(BuildContext context) => Listener(
        onPointerSignal: _onSignal,
        behavior: HitTestBehavior.translucent,
        child: LayoutBuilder(
          builder: (context, box) => Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: box.maxWidth.isFinite && box.maxWidth > widget.maxWidth ? widget.maxWidth : box.maxWidth,
              height: box.maxHeight.isFinite ? box.maxHeight : null,
              child: KeyedSubtree(key: _content, child: widget.child),
            ),
          ),
        ),
      );
}
