import 'dart:math' as math;

import 'package:libmonet/libmonet.dart';
import 'package:test/test.dart';

import 'package:matcher/src/feature_matcher.dart';

Matcher closeToWithPrecision(num? value, [num precision = 2]) =>
    _IsCloseToWithPrecision(value, precision);

class _IsCloseToWithPrecision extends FeatureMatcher<num?> {
  const _IsCloseToWithPrecision(this._expected, this._precision);

  final num? _expected;
  final num _precision;

  @override
  bool typedMatches(num? item, Map<Object?, Object?> matchState) {
    final expected = _expected;

    if (expected == null || item == null) {
      return expected == item;
    }

    if (expected.isInfinite) {
      return expected == item;
    }

    final pow = math.pow(10, _precision + 1);
    final delta = (expected - item).abs();
    final maxDelta = math.pow(10, -_precision) / 2;
    return (delta * pow).round() <= maxDelta * pow;
  }

  @override
  Description describe(Description description) => description
      .add("a numeric value within ")
      .addDescriptionOf(_precision)
      .add(" of ")
      .addDescriptionOf(_expected);

  @override
  Description describeTypedMismatch(
    num? item,
    Description mismatchDescription,
    Map<Object?, Object?> matchState,
    bool verbose,
  ) {
    final expected = _expected;
    if (expected == null || item == null) {
      return mismatchDescription;
    }
    var diff = item - expected;
    if (diff < 0) diff = -diff;
    return mismatchDescription.add(" differs by ").addDescriptionOf(diff);
  }
}

extension EnergyColorsResultExtension<T extends Object> on EnergyColors<T> {
  T get energyMid => middle;

  T get energyEnd => end;

  T? get energyComplementMid => complement?.middle;

  T? get energyComplementEnd => complement?.end;
}

EnergyColors<Hct> energyColorsWithAccents(
  Hct baseColor,
  Hct primaryColor,
  Hct secondaryColor,
  Hct tertiaryColor,
  Hct surfaceColor, {
  required bool isBaseline,
  BaseColorRole? baseColorRole,
  EnergyVersion version = .v0_9_0,
}) => .withAccentsHct(
  version: version,
  baseColor,
  primaryColor,
  secondaryColor,
  tertiaryColor,
  surfaceColor,
  isBaseline: isBaseline,
  baseColorRole: baseColorRole,
);

EnergyColors<int> energyColorsIntWithAccents(
  int baseColor,
  int primaryColor,
  int secondaryColor,
  int tertiaryColor,
  int surfaceColor, {
  required bool isBaseline,
  BaseColorRole? baseColorRole,
  EnergyVersion version = .v0_9_0,
}) => .withAccentsArgb(
  version: version,
  baseColor,
  primaryColor,
  secondaryColor,
  tertiaryColor,
  surfaceColor,
  isBaseline: isBaseline,
  baseColorRole: baseColorRole,
);

EnergyColors<Hct> energyColorsWithHueRotations(
  Hct baseColor,
  bool isDark,
  double rotationDirection,
  double endHueRotation,
  double middleHueRotation, {
  EnergyVersion version = .v0_9_0,
}) => .withHueRotationsHct(
  version: version,
  baseColor,
  isDark,
  rotationDirection,
  endHueRotation,
  middleHueRotation,
);

EnergyColors<int> energyColorsIntWithHueRotations(
  int baseColor,
  bool isDark,
  double rotationDirection,
  double endHueRotation,
  double middleHueRotation, {
  EnergyVersion version = .v0_9_0,
}) => .withHueRotationsArgb(
  version: version,
  baseColor,
  isDark,
  rotationDirection,
  endHueRotation,
  middleHueRotation,
);

EnergyColors<Hct> energyColorsWithHueValues(
  Hct baseColor,
  bool isDark,
  double endHue,
  double middleHue, {
  EnergyVersion version = .v0_9_0,
}) => .withHueValuesHct(version: version, baseColor, isDark, endHue, middleHue);

EnergyColors<int> energyColorsIntWithHueValues(
  int baseColor,
  bool isDark,
  double endHue,
  double middleHue, {
  EnergyVersion version = .v0_9_0,
}) =>
    .withHueValuesArgb(version: version, baseColor, isDark, endHue, middleHue);
