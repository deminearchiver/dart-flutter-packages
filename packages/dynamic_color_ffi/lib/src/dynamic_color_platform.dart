import 'package:dynamic_color_ffi/dynamic_color_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

abstract class DynamicColorPlatform() extends PlatformInterface {
  this : super(token: _token);

  bool get isDynamicColorAvailable {
    throw UnimplementedError(
      "isDynamicColorAvailable has not been implemented.",
    );
  }

  static final Object _token = Object();

  static DynamicColorPlatform _instance = DynamicColorDefault();

  static DynamicColorPlatform get instance => _instance;

  static set instance(DynamicColorPlatform instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }
}
