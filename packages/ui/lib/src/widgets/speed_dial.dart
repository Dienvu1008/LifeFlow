// UX16 (ADR-0132): the + of a screen as a small speed dial: the button opens
// a column of labelled buttons above it and becomes an X that closes them.
// The Overview's (P06b), the Documents' and (UX17) the Calendar's grid.
import 'package:flutter/material.dart';

/// One choice of a [SpeedDial].
class SpeedDialEntry {
  const SpeedDialEntry({required this.key, required this.label, required this.icon, required this.onPressed});
  final String key;
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
}

/// [entries] from top to bottom over the main button. [open] given, the
/// dial follows it (and tells [onOpenChanged]); otherwise it keeps its own.
class SpeedDial extends StatefulWidget {
  const SpeedDial({
    super.key,
    required this.entries,
    required this.mainKey,
    required this.heroTag,
    required this.openTooltip,
    required this.closeTooltip,
    this.open,
    this.onOpenChanged,
  });
  final List<SpeedDialEntry> entries;
  final String mainKey;
  final String heroTag;
  final String openTooltip;
  final String closeTooltip;
  final bool? open;
  final ValueChanged<bool>? onOpenChanged;

  @override
  State<SpeedDial> createState() => _SpeedDialState();
}

class _SpeedDialState extends State<SpeedDial> {
  bool _open = false;

  bool get _shown => widget.open ?? _open;

  void _set(bool v) {
    if (widget.open == null) setState(() => _open = v);
    widget.onOpenChanged?.call(v);
  }

  void _pick(VoidCallback f) {
    _set(false);
    f();
  }

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_shown)
            for (final e in widget.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FloatingActionButton.extended(
                  key: Key(e.key),
                  heroTag: e.key,
                  tooltip: e.label,
                  onPressed: () => _pick(e.onPressed),
                  icon: Icon(e.icon),
                  label: Text(e.label),
                ),
              ),
          FloatingActionButton(
            key: Key(widget.mainKey),
            heroTag: widget.heroTag,
            tooltip: _shown ? widget.closeTooltip : widget.openTooltip,
            onPressed: () => _set(!_shown),
            child: Icon(_shown ? Icons.close : Icons.add),
          ),
        ],
      );
}
