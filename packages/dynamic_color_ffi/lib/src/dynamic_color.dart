import 'package:dynamic_color_ffi/dynamic_color.dart';
import 'package:libmonet/libmonet.dart';
import 'package:material_ui/material_ui.dart';

abstract final class DynamicColor {
  static bool get isDynamicColorAvailable =>
      DynamicColorPlatform.instance.isDynamicColorAvailable;

  static DynamicColorScheme? get dynamicLightColorScheme =>
      DynamicColorPlatform.instance.dynamicLightColorScheme;

  static DynamicColorScheme? get dynamicDarkColorScheme =>
      DynamicColorPlatform.instance.dynamicDarkColorScheme;

  static DynamicColorScheme? dynamicColorScheme(Brightness brightness) =>
      DynamicColorPlatform.instance.dynamicColorScheme(brightness);

  static ResolvedDynamicColorScheme dynamicColorSchemeWithFallback(
    DynamicScheme fallbackScheme,
  ) => DynamicColorPlatform.instance.dynamicColorSchemeWithFallback(
    fallbackScheme,
  );
}
