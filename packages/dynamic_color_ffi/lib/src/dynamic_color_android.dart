import 'package:dynamic_color_ffi/dynamic_color.dart';

class DynamicColorAndroid() extends DynamicColorPlatform {
  static void registerWith() {
    DynamicColorPlatform.instance = DynamicColorAndroid();
  }
}
