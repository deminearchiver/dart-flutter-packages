import 'package:flutter/widgets.dart' as flutter;
import 'package:layout/src/layout/flutter.dart';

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
  Widget build(BuildContext context) => flutter.SliverPersistentHeader(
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
}) extends flutter.SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => builder(context, shrinkOffset, overlapsContent);

  @override
  bool shouldRebuild(_SliverHeaderDelegate oldDelegate) => true;
}
