// UX14 (ADR-0130): a colour of one's own: a square of saturation and
// brightness, a bar of hues, a few ready colours, and the hex code. Written
// here (no new dependency, ADR-0018).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter, LengthLimitingTextInputFormatter;

import '../l10n.dart';

/// Ready colours: red first (the owner's weekend colour), then common ones.
const readyColours = <Color>[
  Color(0xFFD32F2F), // red
  Color(0xFFE91E63), // pink
  Color(0xFFF57C00), // orange
  Color(0xFFFBC02D), // amber
  Color(0xFF388E3C), // green
  Color(0xFF0097A7), // teal
  Color(0xFF1976D2), // blue
  Color(0xFF7B1FA2), // purple
  Color(0xFF5D4037), // brown
  Color(0xFF616161), // grey
];

/// "#RRGGBB" of [c].
String hexOf(Color c) => '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// The colour of "#RRGGBB" or "RRGGBB" (also 3 digits), or null.
Color? colourOfHex(String text) {
  var s = text.trim();
  if (s.startsWith('#')) s = s.substring(1);
  if (s.length == 3) s = s.split('').map((c) => '$c$c').join();
  if (s.length != 6) return null;
  final v = int.tryParse(s, radix: 16);
  return v == null ? null : Color(0xFF000000 | v);
}

/// Asks for a colour, starting at [initial]. Null: cancelled; `(colour:
/// null)`: no colour ([allowNone]).
Future<({Color? colour})?> showColourPicker(BuildContext context,
        {Color? initial, required String title, bool allowNone = true, List<Color> extra = const []}) =>
    showDialog<({Color? colour})>(
      context: context,
      builder: (_) => ColourPickerDialog(initial: initial, title: title, allowNone: allowNone, extra: extra),
    );

class ColourPickerDialog extends StatefulWidget {
  const ColourPickerDialog({super.key, this.initial, required this.title, this.allowNone = true, this.extra = const []});
  final Color? initial;
  final String title;
  final bool allowNone;

  /// More ready colours shown first (the other day's, for one colour for both).
  final List<Color> extra;

  @override
  State<ColourPickerDialog> createState() => _ColourPickerDialogState();
}

class _ColourPickerDialogState extends State<ColourPickerDialog> {
  late HSVColor _hsv = HSVColor.fromColor(widget.initial ?? readyColours.first);
  late final _hex = TextEditingController(text: hexOf(_hsv.toColor()));

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  void _set(HSVColor c, {bool fromHex = false}) => setState(() {
        _hsv = c;
        if (!fromHex) _hex.text = hexOf(c.toColor());
      });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colour = _hsv.toColor();
    final ready = [...widget.extra, for (final c in readyColours) if (!widget.extra.contains(c)) c];
    return AlertDialog(
      key: const Key('colour-picker'),
      title: Text(widget.title),
      content: SizedBox(
        width: 300,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _SaturationValuePad(hsv: _hsv, onChanged: _set),
            const SizedBox(height: 12),
            _HueBar(hsv: _hsv, onChanged: _set),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final c in ready)
                Semantics(
                  button: true,
                  label: hexOf(c),
                  child: InkWell(
                    key: ValueKey('colour-ready-${hexOf(c)}'),
                    customBorder: const CircleBorder(),
                    onTap: () => _set(HSVColor.fromColor(c)),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: c.toARGB32() == colour.toARGB32() ? theme.colorScheme.onSurface : theme.dividerColor,
                            width: c.toARGB32() == colour.toARGB32() ? 2.5 : 1),
                      ),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Container(
                key: const Key('colour-preview'),
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: colour, borderRadius: BorderRadius.circular(8), border: Border.all(color: theme.dividerColor)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  key: const Key('colour-hex'),
                  controller: _hex,
                  decoration: InputDecoration(labelText: l.cpHex, isDense: true),
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[#0-9a-fA-F]')), LengthLimitingTextInputFormatter(7)],
                  onChanged: (t) {
                    final c = colourOfHex(t);
                    if (c != null) _set(HSVColor.fromColor(c), fromHex: true);
                  },
                ),
              ),
            ]),
            const SizedBox(height: 8),
            // How it reads on the screen's background.
            Text(l.cpSample, key: const Key('colour-sample'), style: theme.textTheme.titleSmall?.copyWith(color: colour)),
          ]),
        ),
      ),
      actions: [
        if (widget.allowNone)
          TextButton(
            key: const Key('colour-none'),
            onPressed: () => Navigator.of(context).pop((colour: null)),
            child: Text(l.cpNone),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          key: const Key('colour-use'),
          // The colour now (not the one of the last frame).
          onPressed: () => Navigator.of(context).pop((colour: _hsv.toColor())),
          child: Text(l.cpUse),
        ),
      ],
    );
  }
}

/// Saturation from left to right, brightness from top to bottom.
class _SaturationValuePad extends StatelessWidget {
  const _SaturationValuePad({required this.hsv, required this.onChanged});
  final HSVColor hsv;
  final ValueChanged<HSVColor> onChanged;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        const height = 160.0;
        final width = box.maxWidth;
        void at(Offset p) => onChanged(hsv
            .withSaturation((p.dx / width).clamp(0.0, 1.0))
            .withValue(1 - (p.dy / height).clamp(0.0, 1.0)));
        final hue = HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor();
        return Semantics(
          label: context.l10n.cpShade,
          child: GestureDetector(
            key: const Key('colour-pad'),
            onTapDown: (d) => at(d.localPosition),
            onPanDown: (d) => at(d.localPosition),
            onPanUpdate: (d) => at(d.localPosition),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: height,
                child: Stack(fit: StackFit.expand, children: [
                  DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.white, hue]))),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black]),
                    ),
                  ),
                  Positioned(
                    left: hsv.saturation * width - 8,
                    top: (1 - hsv.value) * height - 8,
                    child: IgnorePointer(
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: const [BoxShadow(blurRadius: 2)],
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        );
      });
}

/// The hues, from red round to red.
class _HueBar extends StatelessWidget {
  const _HueBar({required this.hsv, required this.onChanged});
  final HSVColor hsv;
  final ValueChanged<HSVColor> onChanged;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final width = box.maxWidth;
        void at(Offset p) => onChanged(hsv.withHue((p.dx / width).clamp(0.0, 1.0) * 359.999));
        return Semantics(
          label: context.l10n.cpHue,
          child: GestureDetector(
            key: const Key('colour-hue'),
            onTapDown: (d) => at(d.localPosition),
            onPanDown: (d) => at(d.localPosition),
            onPanUpdate: (d) => at(d.localPosition),
            child: SizedBox(
              height: 24,
              child: Stack(children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(colors: [
                        for (var h = 0; h <= 360; h += 60) HSVColor.fromAHSV(1, h % 360 == 0 && h > 0 ? 359.9 : h.toDouble(), 1, 1).toColor(),
                      ]),
                    ),
                  ),
                ),
                Positioned(
                  left: hsv.hue / 360 * width - 6,
                  top: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Container(
                      width: 12,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: const [BoxShadow(blurRadius: 2)],
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        );
      });
}
