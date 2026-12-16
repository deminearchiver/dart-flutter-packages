import 'package:dynamic_color_ffi/dynamic_color.dart';

abstract final class DynamicColor {
  static bool get isDynamicColorAvailable =>
      DynamicColorPlatform.instance.isDynamicColorAvailable;
}
