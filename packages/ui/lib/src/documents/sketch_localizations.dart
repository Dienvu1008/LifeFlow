// S5-2 (ADR-0150): the Sketch editor's words from LifeFlow's languages
// (FF-ARCH-10; the S5-0 contract §10). `sketch_flutter` asks a
// `SketchLocalizations` for every word it shows; this adapter answers from the
// ARB files in 14 languages. Keyboard shortcuts (Ctrl+Z, Del, P, E) are key
// names, not words, and stay as the package writes them. Names already stored
// in a drawing (a layer, a frame) are the drawing's content and are not
// translated afterwards.
import 'package:flutter/widgets.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart';

import '../l10n/app_localizations.dart';

/// The delegate the app installs, so every [SketchLocalizations.of] under it
/// finds the adapter of the app's language.
const sketchLocalizationsDelegate = SketchLocalizationsDelegate(lifeFlowSketchLocalizations);

/// The adapter for [locale] (English when LifeFlow has no such language).
SketchLocalizations lifeFlowSketchLocalizations(Locale locale) {
  final supported = AppLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);
  return LifeFlowSketchLocalizations(lookupAppLocalizations(supported ? Locale(locale.languageCode) : const Locale('en')));
}

class LifeFlowSketchLocalizations extends SketchLocalizationsEn {
  const LifeFlowSketchLocalizations(this.l);
  final AppLocalizations l;

  @override
  String toolName(SketchTool tool) => switch (tool) {
        SketchTool.pen => l.skToolPen,
        SketchTool.eraser => l.skToolEraser,
        SketchTool.select => l.skToolSelect,
        SketchTool.pan => l.skToolPan,
        SketchTool.shape => l.skToolShape,
        SketchTool.text => l.skToolText,
        SketchTool.sticky => l.skToolSticky,
        SketchTool.frame => l.skToolFrame,
        SketchTool.connector => l.skToolConnector,
      };

  @override
  String shapeKindName(se.ShapeKind kind) => switch (kind) {
        se.ShapeKind.rectangle => l.skShapeRectangle,
        se.ShapeKind.roundedRectangle => l.skShapeRoundedRectangle,
        se.ShapeKind.ellipse => l.skShapeEllipse,
        se.ShapeKind.triangle => l.skShapeTriangle,
        se.ShapeKind.polygon => l.skShapePolygon,
        se.ShapeKind.line => l.skShapeLine,
        se.ShapeKind.arrow => l.skShapeArrow,
        se.ShapeKind.freeform => l.skShapeFreeform,
      };

  @override
  String get modeWhiteboardTooltip => l.skModeWhiteboard;
  @override
  String get modeSketchTooltip => l.skModeSketch;
  @override
  String shapeToolTooltip(String kindName) => l.skShapeTool(kindName);
  @override
  String get insertImage => l.skInsertImage;

  @override
  String get framesMenu => l.skFrames;
  @override
  String get frameSelection => l.skFrameSelection;
  @override
  String get addToSelectedFrame => l.skAddToFrame;
  @override
  String get removeFromFrame => l.skRemoveFromFrame;
  @override
  String get deleteFrameWithContents => l.skDeleteFrameWithContents;

  @override
  String shapeFillName(ShapeFill fill) => switch (fill) {
        ShapeFill.none => l.skFillNone,
        ShapeFill.light => l.skFillLight,
        ShapeFill.solid => l.skFillSolid,
      };
  @override
  String shapeFillTooltip(String fillName) => l.skFillTooltip(fillName);
  @override
  String polygonSidesTooltip(int sides) => l.skPolygonSidesTooltip(sides);
  @override
  String polygonSidesOption(int sides) => l.skPolygonSidesOption(sides);

  @override
  String routingName(se.ConnectorRouting routing) => switch (routing) {
        se.ConnectorRouting.straight => l.skRoutingStraight,
        se.ConnectorRouting.orthogonal => l.skRoutingOrthogonal,
      };
  @override
  String routingTooltip(String routingName) => l.skRoutingTooltip(routingName);
  @override
  String arrowHeadName(se.ArrowHead head) => switch (head) {
        se.ArrowHead.none => l.skHeadNone,
        se.ArrowHead.arrow => l.skHeadArrow,
        se.ArrowHead.triangle => l.skHeadTriangle,
      };
  @override
  String arrowHeadTooltip({required bool start, required String headName}) =>
      start ? l.skHeadStartTooltip(headName) : l.skHeadEndTooltip(headName);
  @override
  String lineDashName(se.LineDash dash) => switch (dash) {
        se.LineDash.solid => l.skDashSolid,
        se.LineDash.dashed => l.skDashDashed,
        se.LineDash.dotted => l.skDashDotted,
      };
  @override
  String lineDashTooltip(String dashName) => l.skDashTooltip(dashName);
  @override
  String get removeWaypoints => l.skRemoveWaypoints;

  @override
  String fontSizeTooltip(String size) => l.skFontSizeTooltip(size);
  @override
  String get bold => l.skBold;
  @override
  String textAlignName(se.TextAlignment align) => switch (align) {
        se.TextAlignment.start => l.skAlignStart,
        se.TextAlignment.center => l.skAlignCenter,
        se.TextAlignment.end => l.skAlignEnd,
      };
  @override
  String textAlignTooltip(String alignName) => l.skAlignTooltip(alignName);
  @override
  String get stickyNoteColor => l.skStickyColor;

  @override
  String brushTypeName(se.BrushType type) => switch (type) {
        se.BrushType.pen => l.skBrushPen,
        se.BrushType.pencil => l.skBrushPencil,
        se.BrushType.basic => l.skBrushBasic,
        se.BrushType.highlighter => l.skBrushHighlighter,
      };
  @override
  String brushTooltip(String typeName) => l.skBrushTooltip(typeName);
  @override
  String colorSwatchLabel(int argb, {required bool selected}) {
    final hex = (argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase();
    return selected ? l.skColorSwatchSelected(hex) : l.skColorSwatch(hex);
  }

  @override
  String brushWidthLabel(double width) => l.skBrushWidth(width.toStringAsFixed(1));
  @override
  String brushOpacityLabel(int percent) => l.skBrushOpacity(percent);

  @override
  String get undo => l.skUndo;
  @override
  String get redo => l.skRedo;
  @override
  String get deleteSelection => l.skDeleteSelection;
  @override
  String get duplicate => l.skDuplicate;
  @override
  String get arrange => l.skArrange;
  @override
  String zOrderName(se.ZOrder order) => switch (order) {
        se.ZOrder.toFront => l.skZToFront,
        se.ZOrder.forward => l.skZForward,
        se.ZOrder.backward => l.skZBackward,
        se.ZOrder.toBack => l.skZToBack,
      };
  @override
  String get alignAndDistribute => l.skAlignAndDistribute;
  @override
  String alignModeName(se.AlignMode mode) => switch (mode) {
        se.AlignMode.left => l.skAlignLeft,
        se.AlignMode.centerX => l.skAlignCenterX,
        se.AlignMode.right => l.skAlignRight,
        se.AlignMode.top => l.skAlignTop,
        se.AlignMode.middle => l.skAlignMiddle,
        se.AlignMode.bottom => l.skAlignBottom,
      };
  @override
  String get distributeHorizontally => l.skDistributeH;
  @override
  String get distributeVertically => l.skDistributeV;
  @override
  String get fitToContent => l.skFitToContent;
  @override
  String get zoom100 => l.skZoom100;
  @override
  String get layers => l.skLayers;

  @override
  String get layersTitle => l.skLayers;
  @override
  String get addLayer => l.skAddLayer;
  @override
  String layerElementCount(int count) => l.skLayerCount(count);
  @override
  String get hideLayer => l.skHideLayer;
  @override
  String get showLayer => l.skShowLayer;
  @override
  String get lockLayer => l.skLockLayer;
  @override
  String get unlockLayer => l.skUnlockLayer;

  @override
  String get untitledSketch => l.skUntitled;
  @override
  String defaultLayerName(int number) => l.skLayerName(number);
  @override
  String defaultFrameTitle(int number) => l.skFrameTitle(number);

  @override
  String get lossySaveTitle => l.skLossyTitle;
  @override
  String lossySaveMessage({required int missing, required int damaged}) {
    final parts = [if (missing > 0) l.skLossyMissing(missing), if (damaged > 0) l.skLossyDamaged(damaged)];
    return l.skLossyMessage(parts.length == 2 ? l.skLossyBoth(parts[0], parts[1]) : parts.join());
  }

  @override
  String get lossySaveConfirm => l.skLossyConfirm;
  @override
  String get cancel => l.cancel;

  @override
  String get activeLayerMissing => l.skActiveLayerMissing;
  @override
  String layerLocked(String layerName) => l.skLayerLocked(layerName);
  @override
  String layerHidden(String layerName) => l.skLayerHidden(layerName);
  @override
  String get selectOneFrame => l.skSelectOneFrame;
  @override
  String get elementLocked => l.skElementLocked;
  @override
  String imageUnavailable({required bool missing}) => missing ? l.skImageMissing : l.skImageDamaged;
  @override
  String connectorEndsDangling(int count) => l.skConnectorEnds(count);
  @override
  String connectorValuesUnknown(int count) => l.skConnectorValues(count);

  @override
  String rejectedMessage(se.RejectionCode code, Map<String, Object?> details) => switch (code) {
        se.RejectionCode.notFound || se.RejectionCode.layerNotFound => l.skRejNotFound,
        se.RejectionCode.alreadyExists => l.skRejAlreadyExists,
        se.RejectionCode.locked => l.skElementLocked,
        se.RejectionCode.insideGroup => l.skRejInsideGroup,
        se.RejectionCode.notTopLevel => l.skRejNotTopLevel,
        se.RejectionCode.connectorsTopLevel => l.skRejConnectorsTopLevel,
        se.RejectionCode.cannotAttach => l.skRejCannotAttach,
        se.RejectionCode.invalidAnchor => l.skRejInvalidAnchor,
        se.RejectionCode.noGeometry => l.skRejNoGeometry,
        se.RejectionCode.notALine => l.skRejNotALine,
        se.RejectionCode.endpointsCoincide => l.skRejEndpointsCoincide,
        se.RejectionCode.notFinite => l.skRejNotFinite,
        se.RejectionCode.wouldFlip => l.skRejWouldFlip,
        se.RejectionCode.rotatedNonUniformScale => l.skRejRotatedNonUniform,
        se.RejectionCode.frameNotRotatable => l.skRejFrameNotRotatable,
        se.RejectionCode.notAFrame => l.skRejNotAFrame,
        se.RejectionCode.frameInFrame => l.skRejFrameInFrame,
        se.RejectionCode.alreadyInFrame => l.skRejAlreadyInFrame,
        se.RejectionCode.notInFrame => l.skRejNotInFrame,
        se.RejectionCode.frameNeedsSize => l.skRejFrameNeedsSize,
        se.RejectionCode.nothingSelected => l.skRejNothingSelected,
        se.RejectionCode.noExtent => l.skRejNoExtent,
        se.RejectionCode.groupNeedsTwo => l.skRejGroupNeedsTwo,
        se.RejectionCode.differentLayers => l.skRejDifferentLayers,
        se.RejectionCode.notAGroup => l.skRejNotAGroup,
        se.RejectionCode.nothingToDuplicate => l.skRejNothingToDuplicate,
        se.RejectionCode.alignNeedsTwo => l.skRejAlignNeedsTwo,
        se.RejectionCode.distributeNeedsThree => l.skRejDistributeNeedsThree,
        se.RejectionCode.lastLayer => l.skRejLastLayer,
        se.RejectionCode.invalidOperation => l.skRejInvalid,
      };

  static String _mb(Object? bytes, {int digits = 1}) => bytes is int ? (bytes / 1048576).toStringAsFixed(digits) : '?';

  @override
  String importRefusedMessage(se.ImportRefusal refusal, Map<String, Object?> details) => switch (refusal) {
        se.ImportRefusal.tooLarge => l.skImportTooLarge(_mb(details['bytes']), _mb(details['limitBytes'], digits: 0)),
        se.ImportRefusal.unsupportedType => l.skImportType,
        se.ImportRefusal.unreadableHeader => l.skImportHeader,
        se.ImportRefusal.tooManyPixels =>
          l.skImportPixels('${details['width']}', '${details['height']}', '${details['limitSide']}'),
      };

  @override
  String imagePlaceholder(ImagePlaceholderReason reason) => switch (reason) {
        ImagePlaceholderReason.missing => l.skPlaceholderMissing,
        ImagePlaceholderReason.damaged => l.skPlaceholderDamaged,
        ImagePlaceholderReason.unreadable => l.skPlaceholderUnreadable,
      };
  @override
  String imageNotExported(String assetId) => l.skImageNotExported(assetId);

  @override
  String get canvasLabel => l.skCanvasLabel;
  @override
  String get textEditorLabel => l.skTextEditorLabel;
}
