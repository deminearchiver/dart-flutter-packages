import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:screen_corners_ffi/screen_corners_ffi_platform_interface.dart';

@deprecated
abstract class ScreenCornersPlatform() extends PlatformInterface {
  @deprecated
  this : super(token: _token);

  ScreenCornersDataPartial? screenCorners() {
    throw UnimplementedError("screenCorners() has not been implemented.");
  }

  static final Object _token = Object();

  static ScreenCornersPlatform _instance = ScreenCornersDefault();
  static ScreenCornersPlatform get instance => _instance;
  static set instance(ScreenCornersPlatform instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }
}

@deprecated
class ScreenCornersDefault() extends ScreenCornersPlatform {
  @deprecated
  this;

  @override
  ScreenCornersDataPartial? screenCorners() => null;

  static void registerWith() {
    ScreenCornersPlatform.instance = ScreenCornersDefault();
  }
}
