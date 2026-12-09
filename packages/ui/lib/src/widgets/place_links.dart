// UX5 (ADR-0116): a task's or an event's place (a name, details, and a map
// point read from coordinates or a pasted map link) and its web links.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;

/// Opens [place] on a map outside the app; says so when nothing can.
Future<void> openPlaceOnMap(BuildContext context, WidgetRef ref, PlaceInput place) async {
  final url = mapUrlOf(place);
  if (url == null) return;
  final ok = await ref.read(linkOpenerProvider)(url);
  if (!ok && context.mounted) showMessage(context, context.l10n.linkOpenFailed);
}

Future<void> openWebLink(BuildContext context, WidgetRef ref, LinkInput link) async {
  final url = Uri.tryParse(link.url);
  final ok = url != null && await ref.read(linkOpenerProvider)(url);
  if (!ok && context.mounted) showMessage(context, context.l10n.linkOpenFailed);
}

/// What the place fields hold while they are edited.
/// Notifies on any edit and when a short link has been read, so whatever
/// depends on the draft (Save, the map button) follows it.
class PlaceDraft extends ChangeNotifier {
  PlaceDraft([PlaceInput? initial])
      : name = TextEditingController(text: initial?.name ?? ''),
        detail = TextEditingController(text: initial?.detail ?? ''),
        point = TextEditingController(
            text: initial != null && initial.hasCoordinates
                ? formatCoordinates(initial.latitude!, initial.longitude!)
                : '') {
    for (final c in [name, detail, point]) {
      c.addListener(notifyListeners);
    }
  }
  final TextEditingController name;
  final TextEditingController detail;

  /// Coordinates or a map link, as typed or pasted.
  final TextEditingController point;

  /// A short link followed on request, read in place of [point]'s text.
  ({double lat, double lng})? _resolved;
  String? _resolvedFor;

  /// Records the map point a short link led to, for the text [typed].
  void resolve(({double lat, double lng}) point, String typed) {
    _resolved = point;
    _resolvedFor = typed;
    notifyListeners();
  }

  ({double lat, double lng})? get coordinates =>
      _resolvedFor == point.text ? _resolved : parseCoordinates(point.text);

  /// Text in the point field that gives no map point.
  bool get pointUnread => point.text.trim().isNotEmpty && coordinates == null;

  /// The place to store (null = none).
  PlaceInput? build() {
    final c = coordinates;
    return PlaceInput(name: name.text, detail: detail.text, latitude: c?.lat, longitude: c?.lng).normalized();
  }

  @override
  void dispose() {
    name.dispose();
    detail.dispose();
    point.dispose();
    super.dispose();
  }
}

/// The three place fields, with what the point field was read as.
class PlaceFields extends ConsumerStatefulWidget {
  const PlaceFields({super.key, required this.draft, this.nameKey = const Key('place-name'), this.autofocus = false});
  final PlaceDraft draft;
  final Key nameKey;
  final bool autofocus;

  @override
  ConsumerState<PlaceFields> createState() => _PlaceFieldsState();
}

class _PlaceFieldsState extends ConsumerState<PlaceFields> {
  bool _reading = false;
  String? _failed;

  @override
  void initState() {
    super.initState();
    widget.draft.addListener(_changed);
  }

  @override
  void dispose() {
    widget.draft.removeListener(_changed);
    super.dispose();
  }

  // A failed short link is said until the point text changes ([_failed]
  // holds the text it failed for).
  void _changed() => setState(() {});

  Future<void> _readShortLink(Future<Uri?> Function(Uri) resolve) async {
    final d = widget.draft;
    final typed = d.point.text;
    setState(() => _reading = true);
    final url = await resolve(Uri.parse(typed.trim()));
    if (!mounted) return;
    final c = url == null ? null : parseCoordinates(url.toString());
    setState(() {
      _reading = false;
      if (c == null) _failed = typed;
    });
    if (c != null) d.resolve(c, typed);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final d = widget.draft;
    final c = d.coordinates;
    final resolve = ref.watch(shortLinkResolverProvider);
    final short = c == null && isShortMapLink(d.point.text);
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        key: widget.nameKey,
        controller: d.name,
        autofocus: widget.autofocus,
        maxLength: maxPlaceNameLength,
        buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
        decoration: InputDecoration(labelText: l.locationOptional, hintText: l.placeNameHint),
      ),
      TextField(
        key: const Key('place-detail'),
        controller: d.detail,
        minLines: 1,
        maxLines: 3,
        maxLength: maxPlaceDetailLength,
        buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
        decoration: InputDecoration(labelText: l.placeDetail, hintText: l.placeDetailHint),
      ),
      TextField(
        key: const Key('place-point'),
        controller: d.point,
        maxLength: maxLinkLength,
        buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
        decoration: InputDecoration(
          labelText: l.placePoint,
          hintText: l.placePointHint,
          prefixIcon: const Icon(Icons.pin_drop_outlined),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(top: 4),
        child: c != null
            ? Text(l.placeFound(formatCoordinates(c.lat, c.lng)),
                key: const Key('place-found'), style: theme.textTheme.bodySmall)
            : short && resolve != null && _failed != d.point.text
                ? Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: _reading
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : TextButton.icon(
                            key: const Key('place-read-short'),
                            onPressed: () => _readShortLink(resolve),
                            icon: const Icon(Icons.link),
                            label: Text(l.placeReadShortLink),
                          ),
                  )
                : d.pointUnread
                    ? Text(short ? l.placeShortLinkFailed : l.placeNotFound,
                        key: const Key('place-not-found'),
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error))
                    : const SizedBox.shrink(),
      ),
    ]);
  }
}

/// The place in a dialog. Pops `(place,)`: null place = remove it; null
/// result = cancelled.
class PlaceDialog extends StatefulWidget {
  const PlaceDialog({super.key, this.initial});
  final PlaceInput? initial;

  @override
  State<PlaceDialog> createState() => _PlaceDialogState();
}

class _PlaceDialogState extends State<PlaceDialog> {
  late final _draft = PlaceDraft(widget.initial);

  @override
  void initState() {
    super.initState();
    // Save waits while the point field gives no map point.
    _draft.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _draft.removeListener(_changed);
    _draft.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(widget.initial == null ? l.placeAdd : l.placeEdit),
      content: SizedBox(width: 420, child: SingleChildScrollView(child: PlaceFields(draft: _draft, autofocus: true))),
      actions: [
        if (widget.initial != null)
          TextButton(key: const Key('place-remove'), onPressed: () => Navigator.pop(context, (null,)), child: Text(l.placeRemove)),
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
          key: const Key('place-save'),
          onPressed: _draft.pointUnread ? null : () => Navigator.pop(context, (_draft.build(),)),
          child: Text(l.save),
        ),
      ],
    );
  }
}

/// The place as a row: its name and details, the map point; a button
/// opens the map, a tap edits it ([onEdit] null: read only).
class PlaceTile extends ConsumerWidget {
  const PlaceTile({super.key, required this.place, this.onEdit});
  final PlaceInput? place;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final p = place;
    if (p == null) {
      return ListTile(
        key: const Key('place-tile'),
        leading: const Icon(Icons.place_outlined),
        title: Text(l.placeAdd),
        onTap: onEdit,
      );
    }
    final title = (p.name?.trim().isNotEmpty ?? false) ? p.name! : (p.detail ?? formatCoordinates(p.latitude!, p.longitude!));
    final lines = [
      if ((p.name?.trim().isNotEmpty ?? false) && (p.detail?.trim().isNotEmpty ?? false)) p.detail!,
      if (p.hasCoordinates) formatCoordinates(p.latitude!, p.longitude!),
    ];
    return ListTile(
      key: const Key('place-tile'),
      leading: const Icon(Icons.place_outlined),
      title: Text(title),
      subtitle: lines.isEmpty ? null : Text(lines.join('\n')),
      isThreeLine: lines.length > 1,
      onTap: onEdit,
      trailing: mapUrlOf(p) == null
          ? null
          : IconButton(
              key: const Key('place-open-map'),
              tooltip: l.placeOpenMap,
              icon: const Icon(Icons.map_outlined),
              onPressed: () => openPlaceOnMap(context, ref, p),
            ),
    );
  }
}

/// A web link with its optional title. Pops the link, or null.
class LinkDialog extends StatefulWidget {
  const LinkDialog({super.key, this.initial});
  final LinkInput? initial;

  @override
  State<LinkDialog> createState() => _LinkDialogState();
}

class _LinkDialogState extends State<LinkDialog> {
  late final _url = TextEditingController(text: widget.initial?.url ?? '');
  late final _title = TextEditingController(text: widget.initial?.title ?? '');
  String? _error;

  @override
  void dispose() {
    _url.dispose();
    _title.dispose();
    super.dispose();
  }

  void _save() {
    final url = normalizeLink(_url.text);
    if (url == null) {
      setState(() => _error = context.l10n.linkInvalid);
      return;
    }
    final title = _title.text.trim();
    Navigator.pop(context, LinkInput(url, title: title.isEmpty ? null : title));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(widget.initial == null ? l.linkAdd : l.linkEdit),
      content: SizedBox(
        width: 420,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            key: const Key('link-url'),
            controller: _url,
            autofocus: true,
            keyboardType: TextInputType.url,
            autofillHints: const [AutofillHints.url],
            decoration: InputDecoration(labelText: l.linkUrl, errorText: _error),
            onSubmitted: (_) => _save(),
          ),
          TextField(
            key: const Key('link-title'),
            controller: _title,
            maxLength: maxLinkTitleLength,
            buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
            decoration: InputDecoration(labelText: l.linkTitle),
            onSubmitted: (_) => _save(),
          ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(key: const Key('link-save'), onPressed: _save, child: Text(l.save)),
      ],
    );
  }
}

/// The links: a tap opens one; its menu edits or removes it; a button adds
/// one (up to [maxLinks]). [onChanged] gets the whole new list.
class LinksSection extends ConsumerWidget {
  const LinksSection({super.key, required this.links, required this.onChanged, this.header = true});
  final List<LinkInput> links;
  /// Null: read only (UX10: a time's page shows its item's links).
  final Future<void> Function(List<LinkInput>)? onChanged;
  final bool header;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    Future<void> add() async {
      final link = await showDialog<LinkInput>(context: context, builder: (_) => const LinkDialog());
      if (link != null) await onChanged!([...links, link]);
    }

    return Column(key: const Key('links-section'), crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (header)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Semantics(header: true, child: Text(l.linksSection, style: Theme.of(context).textTheme.titleSmall)),
        ),
      for (final (i, link) in links.indexed)
        ListTile(
          key: ValueKey('link-$i'),
          leading: const Icon(Icons.link),
          title: Text(link.shown, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: link.title == null ? null : Text(link.url, maxLines: 1, overflow: TextOverflow.ellipsis),
          onTap: () => openWebLink(context, ref, link),
          trailing: onChanged == null
              ? null
              : PopupMenuButton<String>(
            tooltip: l.actionsForTitle(link.shown),
            onSelected: (a) async {
              if (a == 'remove') {
                await onChanged!([...links]..removeAt(i));
                return;
              }
              final edited = await showDialog<LinkInput>(context: context, builder: (_) => LinkDialog(initial: link));
              if (edited != null) await onChanged!([...links]..[i] = edited);
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'edit', child: Text(l.linkEdit)),
              PopupMenuItem(value: 'remove', child: Text(l.linkRemove)),
            ],
          ),
        ),
      if (onChanged != null && links.length < maxLinks)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: TextButton.icon(key: const Key('link-add'), onPressed: add, icon: const Icon(Icons.add_link), label: Text(l.linkAdd)),
        ),
    ]);
  }
}
