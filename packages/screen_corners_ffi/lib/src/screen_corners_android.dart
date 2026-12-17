import 'dart:ui';

import 'package:screen_corners_ffi/screen_corners_ffi_platform_interface.dart';

@deprecated
class ScreenCornersAndroid() extends ScreenCornersPlatform {
  @deprecated
  this;

  @override
  ScreenCornersDataPartial? screenCorners() {
    final view = PlatformDispatcher.instance.implicitView;
    if (view == null) return null;

    final displayCornerRadii = view.displayCornerRadii;
    if (displayCornerRadii == null) return null;

    final devicePixelRatio = view.devicePixelRatio;
    return ScreenCornersData.from(
      topLeft: displayCornerRadii.topLeft / devicePixelRatio,
      topRight: displayCornerRadii.topRight / devicePixelRatio,
      bottomLeft: displayCornerRadii.bottomLeft / devicePixelRatio,
      bottomRight: displayCornerRadii.bottomRight / devicePixelRatio,
    );
  }

  static void registerWith() {
    ScreenCornersPlatform.instance = ScreenCornersAndroid();
  }
}
