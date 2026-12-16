import 'package:dynamic_color_ffi/dynamic_color.dart';

import 'jni_bindings.g.dart' as jb;

class DynamicColorAndroid() extends DynamicColorPlatform {
  @override
  bool get isDynamicColorAvailable =>
      jb.DynamicColorPlugin.isDynamicColorAvailable;

  static void registerWith() {
    DynamicColorPlatform.instance = DynamicColorAndroid();
  }
}
