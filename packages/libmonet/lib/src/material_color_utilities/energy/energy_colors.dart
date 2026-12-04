import 'package:meta/meta.dart';

import '../hct/hct.dart';
import 'energy_color_spec.dart';

/// The role of the base color, used to determine hue strategy for Energy colors.
enum BaseColorRole { primary, secondary, tertiary, surface, others }

/// The version of the energy color spec to use.
enum EnergyVersion { v0_9_0, v1_0_0, v1_1_0 }

@immutable
abstract final class const EnergyColorPair<T extends Object>._() {
  T get middle;

  T get end;

  EnergyColorPair<R> map<R extends Object>(R Function(T value) transform) =>
      _EnergyColorPair(middle: transform(middle), end: transform(end));

  @override
  String toString() => "EnergyColorPair(middle: $middle, end: $end)";
}

final class const _EnergyColorPair<T extends Object>({
  @override required final T middle,
  @override required final T end,
}) extends EnergyColorPair<T> {
  this : super._();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _EnergyColorPair<Object> &&
          middle == other.middle &&
          end == other.end;

  @override
  int get hashCode => Object.hash(middle, end);
}

/// Facade for Energy Color Generation. Delegates to versioned specifications.
@immutable
abstract final class const EnergyColors<T extends Object>._()
    implements EnergyColorPair<T> {
  @override
  T get middle;

  @override
  T get end;

  EnergyColorPair<T>? get complement;

  @override
  EnergyColors<R> map<R extends Object>(R Function(T value) transform) =>
      _EnergyColors(
        middle: transform(middle),
        end: transform(end),
        complement: complement?.map(transform),
      );

  @override
  String toString() =>
      "EnergyColors(middle: $middle, end: $end"
      "${complement != null ? ", complement: $complement" : ""})";

  static EnergyColors<Hct> _hctFromHctList(List<Hct> hcts) => _EnergyColors(
    middle: hcts[0],
    end: hcts[1],
    complement: hcts.length >= 4
        ? _EnergyColorPair(middle: hcts[2], end: hcts[3])
        : null,
  );

  static EnergyColors<int> _argbFromHctList(List<Hct> hcts) => _EnergyColors(
    middle: hcts[0].toInt(),
    end: hcts[1].toInt(),
    complement: hcts.length >= 4
        ? _EnergyColorPair(middle: hcts[2].toInt(), end: hcts[3].toInt())
        : null,
  );

  /// Generates energy colors (or energy complement colors) using Material theme
  /// inputs.
  static EnergyColors<Hct> withAccentsHct(
    Hct baseColor,
    Hct primaryColor,
    Hct secondaryColor,
    Hct tertiaryColor,
    Hct surfaceColor, {
    required bool isBaseline,
    BaseColorRole? baseColorRole,
    EnergyVersion version = .v0_9_0,
  }) {
    final result = EnergyColorSpec(version).withAccents(
      baseColor,
      primaryColor,
      secondaryColor,
      tertiaryColor,
      surfaceColor,
      isBaseline: isBaseline,
      baseColorRole: baseColorRole,
    );
    return _hctFromHctList(result);
  }

  /// Generates energy colors (or energy complement colors) using Material theme
  /// inputs.
  static EnergyColors<int> withAccentsArgb(
    int baseColor,
    int primaryColor,
    int secondaryColor,
    int tertiaryColor,
    int surfaceColor, {
    required bool isBaseline,
    BaseColorRole? baseColorRole,
    EnergyVersion version = .v0_9_0,
  }) {
    final result = EnergyColorSpec(version).withAccents(
      .fromInt(baseColor),
      .fromInt(primaryColor),
      .fromInt(secondaryColor),
      .fromInt(tertiaryColor),
      .fromInt(surfaceColor),
      isBaseline: isBaseline,
      baseColorRole: baseColorRole,
    );
    return _argbFromHctList(result);
  }

  /// Generates energy colors based on hue rotations from a base color.
  static EnergyColors<Hct> withHueRotationsHct(
    Hct baseColor,
    bool isDark,
    double rotationDirection,
    double endHueRotation,
    double middleHueRotation, {
    EnergyVersion version = .v0_9_0,
  }) {
    final result = EnergyColorSpec(version).withHueRotations(
      baseColor,
      isDark,
      rotationDirection,
      endHueRotation,
      middleHueRotation,
    );
    return _hctFromHctList(result);
  }

  /// Generates energy colors based on hue rotations from a base color.
  static EnergyColors<int> withHueRotationsArgb(
    int baseColor,
    bool isDark,
    double rotationDirection,
    double endHueRotation,
    double middleHueRotation, {
    EnergyVersion version = .v0_9_0,
  }) {
    final result = EnergyColorSpec(version).withHueRotations(
      .fromInt(baseColor),
      isDark,
      rotationDirection,
      endHueRotation,
      middleHueRotation,
    );
    return _argbFromHctList(result);
  }

  /// Generates energy colors based on a base color.
  static EnergyColors<Hct> withHueValuesHct(
    Hct baseColor,
    bool isDark,
    double endHue,
    double middleHue, {
    EnergyVersion version = .v0_9_0,
  }) {
    final result = EnergyColorSpec(version)
        .withHueValues(baseColor, isDark, endHue, middleHue);
    return _hctFromHctList(result);
  }

  /// Generates energy colors based on a base color.
  static EnergyColors<int> withHueValuesArgb(
    int baseColor,
    bool isDark,
    double endHue,
    double middleHue, {
    EnergyVersion version = .v0_9_0,
  }) {
    final result = EnergyColorSpec(version)
        .withHueValues(.fromInt(baseColor), isDark, endHue, middleHue);
    return _argbFromHctList(result);
  }
}

final class const _EnergyColors<T extends Object>({
  @override required final T middle,
  @override required final T end,
  @override final EnergyColorPair<T>? complement,
}) extends EnergyColors<T> {
  this : super._();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _EnergyColors<Object> &&
          middle == other.middle &&
          end == other.end &&
          complement == other.complement;

  @override
  int get hashCode => Object.hash(middle, end, complement);
}
