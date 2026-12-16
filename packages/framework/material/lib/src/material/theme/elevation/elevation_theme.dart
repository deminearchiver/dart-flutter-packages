import 'package:material/src/material/flutter.dart';

@immutable
abstract class const ElevationThemeData() with Diagnosticable {
  const factory values({
    required double level0,
    required double level1,
    required double level2,
    required double level3,
    required double level4,
    required double level5,
  }) = _ElevationThemeData;

  const factory defaults({
    double level0,
    double level1,
    double level2,
    double level3,
    double level4,
    double level5,
  }) = _ElevationThemeData.defaults;

  /// `md.sys.elevation.level0`
  double get level0;

  /// `md.sys.elevation.level1`
  double get level1;

  /// `md.sys.elevation.level2`
  double get level2;

  /// `md.sys.elevation.level3`
  double get level3;

  /// `md.sys.elevation.level4`
  double get level4;

  /// `md.sys.elevation.level5`
  double get level5;

  ElevationThemeData copyWith({
    double? level0,
    double? level1,
    double? level2,
    double? level3,
    double? level4,
    double? level5,
  }) =>
      level0 != null ||
          level1 != null ||
          level2 != null ||
          level3 != null ||
          level4 != null ||
          level5 != null
      ? .values(
          level0: level0 ?? this.level0,
          level1: level1 ?? this.level1,
          level2: level2 ?? this.level2,
          level3: level3 ?? this.level3,
          level4: level4 ?? this.level4,
          level5: level5 ?? this.level5,
        )
      : this;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DoubleProperty("level0", level0))
      ..add(DoubleProperty("level1", level1))
      ..add(DoubleProperty("level2", level2))
      ..add(DoubleProperty("level3", level3))
      ..add(DoubleProperty("level4", level4))
      ..add(DoubleProperty("level5", level5));
  }
}

final class const _ElevationThemeData({
  @override required final double level0,
  @override required final double level1,
  @override required final double level2,
  @override required final double level3,
  @override required final double level4,
  @override required final double level5,
}) extends ElevationThemeData {
  const new defaults({
    double level0 = 0.0,
    double level1 = 1.0,
    double level2 = 3.0,
    double level3 = 6.0,
    double level4 = 8.0,
    double level5 = 12.0,
  }) : this(
         level0: level0,
         level1: level1,
         level2: level2,
         level3: level3,
         level4: level4,
         level5: level5,
       );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ElevationThemeData &&
          level0 == other.level0 &&
          level1 == other.level1 &&
          level2 == other.level2 &&
          level3 == other.level3 &&
          level4 == other.level4 &&
          level5 == other.level5;

  @override
  int get hashCode =>
      Object.hash(level0, level1, level2, level3, level4, level5);
}

class const ElevationTheme({
  super.key,
  required final ElevationThemeData data,
  required super.child,
}) extends InheritedTheme {
  @override
  bool updateShouldNotify(ElevationTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      ElevationTheme(data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<ElevationThemeData>("data", data));
  }

  static ElevationThemeData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ElevationTheme>()?.data;

  static ElevationThemeData of(BuildContext context) =>
      maybeOf(context) ?? const .defaults();
}
