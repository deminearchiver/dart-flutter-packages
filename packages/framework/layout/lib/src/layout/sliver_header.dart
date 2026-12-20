import 'package:flutter/rendering.dart' as flutter;
import 'package:layout/src/layout/flutter.dart';

class const FloatingHeaderSnapConfiguration({
  @override final Curve curve = Curves.ease,
  @override final Duration duration = const Duration(milliseconds: 300),
}) implements flutter.FloatingHeaderSnapConfiguration {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is FloatingHeaderSnapConfiguration &&
          curve == other.curve &&
          duration == other.duration;

  @override
  int get hashCode => Object.hash(runtimeType, curve, duration);
}

class const PersistentHeaderShowOnScreenConfiguration({
  @override final double minShowOnScreenExtent = double.negativeInfinity,
  @override final double maxShowOnScreenExtent = double.infinity,
}) implements flutter.PersistentHeaderShowOnScreenConfiguration {
  this : assert(minShowOnScreenExtent <= maxShowOnScreenExtent);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is PersistentHeaderShowOnScreenConfiguration &&
          minShowOnScreenExtent == other.minShowOnScreenExtent &&
          maxShowOnScreenExtent == other.maxShowOnScreenExtent;

  @override
  int get hashCode =>
      Object.hash(runtimeType, minShowOnScreenExtent, maxShowOnScreenExtent);
}

class const OverScrollHeaderStretchConfiguration({
  @override final double stretchTriggerOffset = 100.0,
  @override final AsyncCallback? onStretchTrigger,
}) implements flutter.OverScrollHeaderStretchConfiguration {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is OverScrollHeaderStretchConfiguration &&
          stretchTriggerOffset == other.stretchTriggerOffset &&
          onStretchTrigger == other.onStretchTrigger;

  @override
  int get hashCode =>
      Object.hash(runtimeType, stretchTriggerOffset, onStretchTrigger);
}

typedef SliverHeaderBuilder = Widget Function(
  BuildContext context,
  double shrinkOffset,
  bool overlapsContent,
);

class const SliverHeader({
  super.key,
  final bool pinned = false,
  final bool floating = false,
  final FloatingHeaderSnapConfiguration? snapConfiguration,
  final PersistentHeaderShowOnScreenConfiguration? showOnScreenConfiguration,
  final OverScrollHeaderStretchConfiguration? stretchConfiguration,
  required final double minExtent,
  required final double maxExtent,
  required final SliverHeaderBuilder builder,
}) extends StatefulWidget {
  @override
  State<SliverHeader> createState() => _SliverHeaderState();
}

// TODO: investigate sometimes creating multiple tickers
class _SliverHeaderState extends State<SliverHeader>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) => SliverPersistentHeader(
    pinned: widget.pinned,
    floating: widget.floating,
    delegate: _SliverHeaderDelegate(
      vsync: this,
      snapConfiguration: widget.snapConfiguration,
      showOnScreenConfiguration: widget.showOnScreenConfiguration,
      stretchConfiguration: widget.stretchConfiguration,
      minExtent: widget.minExtent,
      maxExtent: widget.maxExtent,
      builder: widget.builder,
    ),
  );
}

class const _SliverHeaderDelegate({
  @override final TickerProvider? vsync,
  @override final FloatingHeaderSnapConfiguration? snapConfiguration,
  @override
  final PersistentHeaderShowOnScreenConfiguration? showOnScreenConfiguration,
  @override final OverScrollHeaderStretchConfiguration? stretchConfiguration,
  @override required final double minExtent,
  @override required final double maxExtent,
  required final SliverHeaderBuilder builder,
}) extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => builder(context, shrinkOffset, overlapsContent);

  @override
  bool shouldRebuild(_SliverHeaderDelegate oldDelegate) => true;
}
