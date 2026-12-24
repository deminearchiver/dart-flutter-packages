part of 'sliver_persistent_header.dart';

/// Describes the measured extents and scroll state of a
/// [SliverPersistentHeader].
///
/// Passed to [SliverPersistentHeaderDelegate.build] and
/// [RenderSliverPersistentHeader.updateChild] whenever the header's measured
/// extents, shrink offset, or content overlap changes.
@immutable
class const SliverPersistentHeaderGeometry({
  /// The measured main-axis extent of
  /// [SliverPersistentHeaderDelegate.minExtentPrototype].
  ///
  /// This is the smallest size the header is allowed to reach when it shrinks
  /// at the start of the viewport.
  required final double minExtent,

  /// The measured main-axis extent of
  /// [SliverPersistentHeaderDelegate.maxExtentPrototype].
  ///
  /// This is the size of the header when it is not shrinking at the start of
  /// the viewport.
  required final double maxExtent,

  /// The distance from [maxExtent] towards [minExtent], representing the
  /// current amount by which the header has been shrunk.
  ///
  /// When [shrinkOffset] is zero, the contents will be rendered with the
  /// maximum extent in the main axis. When [shrinkOffset] equals the difference
  /// between [maxExtent] and [minExtent], the contents will be rendered with
  /// the minimum extent in the main axis. For scrolling or floating headers,
  /// [shrinkOffset] may continue to increase up to [maxExtent] as the header
  /// scrolls off screen.
  required final double shrinkOffset,

  /// Whether subsequent slivers (if any) will be rendered beneath this header.
  ///
  /// Typically this is used to decide whether to draw a shadow to simulate the
  /// sliver being above the contents below it. Typically this is true when
  /// [shrinkOffset] is at its greatest value and false otherwise, but that is
  /// not guaranteed. See [NestedScrollView] for an example of a case where
  /// [overlapsContent]'s value can be unrelated to [shrinkOffset].
  required final bool overlapsContent,
}) with Diagnosticable {
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DoubleProperty("minExtent", minExtent))
      ..add(DoubleProperty("maxExtent", maxExtent))
      ..add(DoubleProperty("shrinkOffset", shrinkOffset))
      ..add(DiagnosticsProperty<bool>("overlapsContent", overlapsContent));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is SliverPersistentHeaderGeometry &&
          minExtent == other.minExtent &&
          maxExtent == other.maxExtent &&
          shrinkOffset == other.shrinkOffset &&
          overlapsContent == other.overlapsContent;

  @override
  int get hashCode =>
      Object.hash(minExtent, maxExtent, shrinkOffset, overlapsContent);

  /// A [SliverPersistentHeaderGeometry] with zero extents, zero shrink offset,
  /// and [overlapsContent] set to false.
  static const SliverPersistentHeaderGeometry zero = .new(
    minExtent: 0.0,
    maxExtent: 0.0,
    shrinkOffset: 0.0,
    overlapsContent: false,
  );
}
