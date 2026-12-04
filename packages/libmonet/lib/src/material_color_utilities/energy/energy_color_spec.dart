import 'dart:math' as math;

import '../hct/hct.dart';
import '../utils/math_utils.dart';
import 'energy_colors.dart';

part 'energy_color_spec_090.dart';
part 'energy_color_spec_100.dart';
part 'energy_color_spec_110.dart';

/// Interface for Energy Color Specifications.
sealed class const EnergyColorSpec._() {
  factory(EnergyVersion version) => switch (version) {
    .v0_9_0 => const EnergyColorSpec090(),
    .v1_0_0 => const EnergyColorSpec100(),
    .v1_1_0 => const EnergyColorSpec110(),
  };

  /// Generates energy colors (or energy complement colors) using Material theme
  /// inputs.
  List<Hct> withAccents(
    Hct baseColor,
    Hct primaryColor,
    Hct secondaryColor,
    Hct tertiaryColor,
    Hct surfaceColor, {
    required bool isBaseline,
    BaseColorRole? baseColorRole,
  });

  /// Generates energy colors based on hue rotations from a base color.
  List<Hct> withHueRotations(
    Hct baseColor,
    bool isDark,
    double rotationDirection,
    double endHueRotation,
    double middleHueRotation,
  );

  /// Generates energy colors based on a base color.
  List<Hct> withHueValues(
    Hct baseColor,
    bool isDark,
    double endHue,
    double middleHue,
  );
}
