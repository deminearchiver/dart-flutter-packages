import 'package:flutter/widgets.dart'
    show BorderRadius, BuildContext, MediaQuery;
import 'package:screen_corners_ffi/screen_corners_ffi_platform_interface.dart';

@Deprecated("Use MediaQuery instead.")
abstract final class ScreenCorners {
  @Deprecated("Use MediaQuery.maybeDisplayCornerRadiiOf() instead.")
  static ScreenCornersData? maybeOf(BuildContext context) {
    final borderRadius = MediaQuery.maybeDisplayCornerRadiiOf(context);
    if (borderRadius == null) return null;
    return .fromBorderRadius(borderRadius);
  }

  @Deprecated("Use MediaQuery.displayCornerRadiiOf() instead.")
  static ScreenCornersData of(BuildContext context) {
    final borderRadius = MediaQuery.displayCornerRadiiOf(context);
    if (borderRadius == null) return const .from();
    return .fromBorderRadius(borderRadius);
  }

  @Deprecated("Use MediaQuery.maybeDisplayCornerRadiiOf() instead.")
  static BorderRadius? maybeBorderRadiusOf(BuildContext context) =>
      MediaQuery.maybeDisplayCornerRadiiOf(context);

  @Deprecated("Use MediaQuery.displayCornerRadiiOf() instead.")
  static BorderRadius borderRadiusOf(BuildContext context) =>
      MediaQuery.displayCornerRadiiOf(context) ?? .zero;
}
