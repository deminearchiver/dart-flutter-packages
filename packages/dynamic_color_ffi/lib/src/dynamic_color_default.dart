import 'package:dynamic_color_ffi/dynamic_color_platform_interface.dart';

class DynamicColorDefault() extends DynamicColorPlatform {
  static void registerWith() {
    DynamicColorPlatform.instance = DynamicColorDefault();
  }
}
