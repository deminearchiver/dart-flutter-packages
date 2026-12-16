import 'package:dynamic_color_ffi/dynamic_color_platform_interface.dart';
import 'package:libmonet/libmonet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

abstract class DynamicColorPlatform() extends PlatformInterface {
  this : super(token: _token);

  bool get isDynamicColorAvailable {
    throw UnimplementedError(
      "isDynamicColorAvailable has not been implemented.",
    );
  }

  DynamicColorScheme? get dynamicLightColorScheme {
    throw UnimplementedError(
      "dynamicLightColorScheme has not been implemented.",
    );
  }

  DynamicColorScheme? get dynamicDarkColorScheme {
    throw UnimplementedError(
      "dynamicDarkColorScheme has not been implemented.",
    );
  }

  DynamicColorScheme? dynamicColorScheme(Brightness brightness) {
    throw UnimplementedError("dynamicColorScheme() has not been implemented.");
  }

  ResolvedDynamicColorScheme dynamicColorSchemeWithFallback(
    DynamicScheme fallbackScheme,
  ) {
    throw UnimplementedError(
      "dynamicColorSchemeWithFallback() has not been implemented.",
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
