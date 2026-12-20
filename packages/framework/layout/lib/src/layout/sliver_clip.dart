import 'package:layout/src/layout/flutter.dart';

/// [SliverClip] clips its sliver child from its paintOrigin to its paintExtent.
/// Also clips off any overlap if [clipOverlap] is `true`
class const SliverClip({
  super.key,

  /// Whether or not any overlap with previous slivers should be clipped
  /// default value is `true`
  final bool clipOverlap = true,
  super.child,
}) extends SingleChildRenderObjectWidget {
  @override
  RenderSliverClip createRenderObject(BuildContext context) =>
      RenderSliverClip(clipOverlap: clipOverlap);

  @override
  void updateRenderObject(BuildContext context, RenderSliverClip renderObject) {
    renderObject.clipOverlap = clipOverlap;
  }
}

class RenderSliverClip({required var bool _clipOverlap})
    extends RenderProxySliver {
  /// Whether or not any overlap with previous slivers should be clipped
  /// default value is `true`
  bool get clipOverlap => _clipOverlap;
  set clipOverlap(bool value) {
    if (_clipOverlap != value) {
      _clipOverlap = value;
      markNeedsPaint();
    }
  }

  @visibleForTesting
  Rect? get clipRect => _clipRect;
  Rect? _clipRect;

  Rect calculateClipRect() {
    final axisDirection = applyGrowthDirectionToAxisDirection(
      constraints.axisDirection,
      constraints.growthDirection,
    );
    final overlapCorrection = (clipOverlap ? constraints.overlap : 0.0);
    return switch (axisDirection) {
      .up => .fromLTWH(
        0,
        0,
        constraints.crossAxisExtent,
        geometry!.paintExtent - overlapCorrection,
      ),
      .right => .fromLTWH(
        geometry!.paintOrigin + overlapCorrection,
        0,
        geometry!.paintExtent - overlapCorrection,
        constraints.crossAxisExtent,
      ),
      .down => .fromLTWH(
        0,
        geometry!.paintOrigin + overlapCorrection,
        constraints.crossAxisExtent,
        geometry!.paintExtent - overlapCorrection,
      ),
      .left => .fromLTWH(
        0,
        0,
        geometry!.paintExtent - overlapCorrection,
        constraints.crossAxisExtent,
      ),
    };
  }

  @override
  bool hitTestChildren(
    SliverHitTestResult result, {
    required double mainAxisPosition,
    required double crossAxisPosition,
  }) {
    final overlapCorrection = (clipOverlap ? constraints.overlap : 0.0);
    return child != null &&
        clipRect != null &&
        child!.geometry!.hitTestExtent > 0.0 &&
        mainAxisPosition > (geometry!.paintOrigin + overlapCorrection) &&
        mainAxisPosition <
            (geometry!.paintOrigin +
                overlapCorrection +
                (constraints.axis == .vertical
                    ? clipRect!.height
                    : clipRect!.width)) &&
        child!.hitTest(
          result,
          mainAxisPosition: mainAxisPosition,
          crossAxisPosition: crossAxisPosition,
        );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    _clipRect = calculateClipRect();
    layer = context.pushClipRect(
      needsCompositing,
      offset,
      clipRect!,
      super.paint,
      oldLayer: layer as ClipRectLayer?,
    );
  }
}
