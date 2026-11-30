// P06d: a panel that opens from the top down and closes back up, instead of
// appearing and vanishing. While it is closed the child is not built, so a
// closed panel costs nothing and is not found by a finder. With the system's
// "reduce motion" setting the controller shortens the move to almost nothing.
import 'package:flutter/material.dart';

class AnimatedReveal extends StatefulWidget {
  const AnimatedReveal({
    super.key,
    required this.open,
    required this.child,
    this.duration = const Duration(milliseconds: 220),
  });
  final bool open;
  final Widget child;
  final Duration duration;

  @override
  State<AnimatedReveal> createState() => _AnimatedRevealState();
}

class _AnimatedRevealState extends State<AnimatedReveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
    value: widget.open ? 1 : 0,
  )..addStatusListener((_) {
      // Built while it moves or is open; dropped once it is closed.
      if (mounted) setState(() {});
    });
  late final Animation<double> _size = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);

  @override
  void didUpdateWidget(AnimatedReveal old) {
    super.didUpdateWidget(old);
    if (widget.open == old.open) return;
    // (With the system's "reduce motion" the controller itself runs about twenty
    // times faster, so it is almost at once.)
    if (widget.open) {
      _c.forward();
    } else {
      _c.reverse();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.open && _c.isDismissed) return const SizedBox(width: double.infinity);
    return ClipRect(
      child: SizeTransition(
        sizeFactor: _size,
        alignment: Alignment.topCenter, // grows from the top edge, shrinks back to it
        child: FadeTransition(opacity: _size, child: widget.child),
      ),
    );
  }
}
