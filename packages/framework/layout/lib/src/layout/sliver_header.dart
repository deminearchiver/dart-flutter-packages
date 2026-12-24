/// @docImport 'package:flutter/material.dart';
library;

import 'package:flutter/widgets.dart' as flutter;
import 'package:layout/src/layout/flutter.dart';

// TODO: investigate headers sometimes creating multiple tickers

typedef SliverStaticPersistentHeaderWidgetBuilder = Widget Function(
  BuildContext context,
  double shrinkOffset,
  bool overlapsContent,
);

/// A sliver whose size varies when the sliver is scrolled to the edge
/// of the viewport opposite the sliver's [GrowthDirection].
///
/// In the normal case of a [CustomScrollView] with no centered sliver, this
/// sliver will vary its size when scrolled to the leading edge of the viewport.
class const SliverStaticPersistentHeaderBuilder({
  super.key,

  /// Whether to stick the header to the start of the viewport once it has
  /// reached its minimum size.
  ///
  /// If this is false, the header will continue scrolling off the screen after
  /// it has shrunk to its minimum extent.
  final bool pinned = false,

  /// Whether the header should immediately grow again if the user reverses
  /// scroll direction.
  ///
  /// If this is false, the header only grows again once the user reaches the
  /// part of the viewport that contains the sliver.
  ///
  /// The [snapConfiguration] is ignored unless [floating] is true.
  final bool floating = false,

  /// Specifies how floating headers should animate in and out of view.
  ///
  /// If the value of this property is null, then floating headers will
  /// not animate into place.
  ///
  /// This is only used for floating headers (those with
  /// [SliverStaticPersistentHeaderBuilder.floating] set to true).
  ///
  /// Defaults to null.
  final FloatingHeaderSnapConfiguration? snapConfiguration,

  /// Specifies an [AsyncCallback] and offset for execution.
  ///
  /// If the value of this property is null, then callback will not be
  /// triggered.
  ///
  /// This is only used for stretching headers (those with
  /// [SliverAppBar.stretch] set to true).
  ///
  /// Defaults to null.
  final OverScrollHeaderStretchConfiguration? stretchConfiguration,

  /// Specifies how floating headers and pinned headers should behave in
  /// response to [RenderObject.showOnScreen] calls.
  ///
  /// Defaults to null.
  final PersistentHeaderShowOnScreenConfiguration? showOnScreenConfiguration,

  /// The smallest size to allow the header to reach, when it shrinks at the
  /// start of the viewport.
  ///
  /// This must return a value equal to or less than [maxExtent].
  required final double minExtent,

  /// The size of the header when it is not shrinking at the top of the
  /// viewport.
  ///
  /// This must return a value equal to or greater than [minExtent].
  required final double maxExtent,

  required final SliverStaticPersistentHeaderWidgetBuilder builder,
}) extends StatefulWidget {
  @override
  State<SliverStaticPersistentHeaderBuilder> createState() =>
      _SliverStaticPersistentHeaderBuilderState();
}

class _SliverStaticPersistentHeaderBuilderState
    extends State<SliverStaticPersistentHeaderBuilder>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) => flutter.SliverPersistentHeader(
    pinned: widget.pinned,
    floating: widget.floating,
    delegate: _SliverStaticPersistentHeaderDelegate(
      vsync: this,
      snapConfiguration: widget.snapConfiguration,
      stretchConfiguration: widget.stretchConfiguration,
      showOnScreenConfiguration: widget.showOnScreenConfiguration,
      minExtent: widget.minExtent,
      maxExtent: widget.maxExtent,
      builder: widget.builder,
    ),
  );
}

@immutable
class const _SliverStaticPersistentHeaderDelegate({
  @override final TickerProvider? vsync,
  @override final FloatingHeaderSnapConfiguration? snapConfiguration,
  @override final OverScrollHeaderStretchConfiguration? stretchConfiguration,
  @override
  final PersistentHeaderShowOnScreenConfiguration? showOnScreenConfiguration,
  @override required final double minExtent,
  @override required final double maxExtent,
  required final SliverStaticPersistentHeaderWidgetBuilder builder,
}) extends flutter.SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => builder(context, shrinkOffset, overlapsContent);

  @override
  bool shouldRebuild(_SliverStaticPersistentHeaderDelegate oldDelegate) => true;
}

typedef SliverDynamicPersistentHeaderWidgetBuilder = Widget Function(
  BuildContext context,
  SliverPersistentHeaderGeometry geometry,
);

/// A sliver whose size varies when the sliver is scrolled to the edge
/// of the viewport opposite the sliver's [GrowthDirection].
///
/// In the normal case of a [CustomScrollView] with no centered sliver, this
/// sliver will vary its size when scrolled to the leading edge of the viewport.
class const SliverDynamicPersistentHeaderBuilder({
  super.key,

  /// Whether to stick the header to the start of the viewport once it has
  /// reached its minimum size.
  ///
  /// If this is false, the header will continue scrolling off the screen after
  /// it has shrunk to its minimum extent.
  final bool pinned = false,

  /// Whether the header should immediately grow again if the user reverses
  /// scroll direction.
  ///
  /// If this is false, the header only grows again once the user reaches the
  /// part of the viewport that contains the sliver.
  ///
  /// The [snapConfiguration] is ignored unless [floating] is true.
  final bool floating = false,

  /// Specifies how floating headers should animate in and out of view.
  ///
  /// If the value of this property is null, then floating headers will
  /// not animate into place.
  ///
  /// This is only used for floating headers (those with
  /// [SliverDynamicPersistentHeaderBuilder.floating] set to true).
  ///
  /// Defaults to null.
  final FloatingHeaderSnapConfiguration? snapConfiguration,

  /// Specifies an [AsyncCallback] and offset for execution.
  ///
  /// If the value of this property is null, then callback will not be
  /// triggered.
  ///
  /// This is only used for stretching headers (those with
  /// [SliverAppBar.stretch] set to true).
  ///
  /// Defaults to null.
  final OverScrollHeaderStretchConfiguration? stretchConfiguration,

  /// Specifies how floating headers and pinned headers should behave in
  /// response to [RenderObject.showOnScreen] calls.
  ///
  /// Defaults to null.
  final PersistentHeaderShowOnScreenConfiguration? showOnScreenConfiguration,

  /// Laid out to define the smallest size to allow the header to reach when it
  /// shrinks at the start of the viewport.
  ///
  /// Its measured main-axis extent must be less than or equal to that of
  /// [maxExtentPrototype].
  ///
  /// This widget is never made visible.
  required final Widget minExtentPrototype,

  /// Laid out to define the size of the header when it is not shrinking at the
  /// top of the viewport.
  ///
  /// Its measured main-axis extent must be greater than or equal to that of
  /// [minExtentPrototype].
  ///
  /// This widget is never made visible.
  required final Widget maxExtentPrototype,

  required final SliverDynamicPersistentHeaderWidgetBuilder builder,
}) extends StatefulWidget {
  @override
  State<SliverDynamicPersistentHeaderBuilder> createState() =>
      _SliverDynamicPersistentHeaderBuilderState();
}

class _SliverDynamicPersistentHeaderBuilderState
    extends State<SliverDynamicPersistentHeaderBuilder>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) => SliverPersistentHeader(
    pinned: widget.pinned,
    floating: widget.floating,
    delegate: _SliverDynamicPersistentHeaderDelegate(
      vsync: this,
      snapConfiguration: widget.snapConfiguration,
      stretchConfiguration: widget.stretchConfiguration,
      showOnScreenConfiguration: widget.showOnScreenConfiguration,
      minExtentPrototype: widget.minExtentPrototype,
      maxExtentPrototype: widget.maxExtentPrototype,
      builder: widget.builder,
    ),
  );
}

@immutable
class const _SliverDynamicPersistentHeaderDelegate({
  @override final TickerProvider? vsync,
  @override final FloatingHeaderSnapConfiguration? snapConfiguration,
  @override final OverScrollHeaderStretchConfiguration? stretchConfiguration,
  @override
  final PersistentHeaderShowOnScreenConfiguration? showOnScreenConfiguration,
  @override required final Widget minExtentPrototype,
  @override required final Widget maxExtentPrototype,
  required final SliverDynamicPersistentHeaderWidgetBuilder builder,
}) extends SliverPersistentHeaderDelegate {
  @override
  Widget build(BuildContext context, SliverPersistentHeaderGeometry geometry) =>
      builder(context, geometry);

  @override
  bool shouldRebuild(_SliverDynamicPersistentHeaderDelegate oldDelegate) =>
      true;
}
