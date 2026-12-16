import 'dart:ui';

import 'package:dynamic_color_ffi/dynamic_color_platform_interface.dart';
import 'package:libmonet/libmonet.dart';

class DynamicColorDefault() extends DynamicColorPlatform {
  @override
  bool get isDynamicColorAvailable => false;

  @override
  DynamicColorScheme? get dynamicLightColorScheme => null;

  @override
  DynamicColorScheme? get dynamicDarkColorScheme => null;

  @override
  DynamicColorScheme? dynamicColorScheme(Brightness brightness) => null;

  @override
  ResolvedDynamicColorScheme dynamicColorSchemeWithFallback(
    DynamicScheme fallbackScheme,
  ) =>
      DynamicColorScheme(brightness: fallbackScheme.isDark ? .dark : .light)
          .resolve(fallbackScheme);

  static void registerWith() {
    DynamicColorPlatform.instance = DynamicColorDefault();
  }
}
