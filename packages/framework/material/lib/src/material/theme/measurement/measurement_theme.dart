import 'package:material/src/material/flutter.dart';

@immutable
abstract class const MeasurementThemeData() with Diagnosticable {
  const factory values({
    required double space0,
    required double space25,
    required double space50,
    required double space75,
    required double space100,
    required double space125,
    required double space150,
    required double space175,
    required double space200,
    required double space250,
    required double space300,
    required double space400,
    required double space450,
    required double space500,
    required double space600,
    required double space700,
    required double space800,
    required double space900,
  }) = _MeasurementThemeData;

  const factory defaults({
    double space0,
    double space25,
    double space50,
    double space75,
    double space100,
    double space125,
    double space150,
    double space175,
    double space200,
    double space250,
    double space300,
    double space400,
    double space450,
    double space500,
    double space600,
    double space700,
    double space800,
    double space900,
  }) = _MeasurementThemeData.defaults;

  const factory linear(
    double base, {
    double? space0,
    double? space25,
    double? space50,
    double? space75,
    double? space100,
    double? space125,
    double? space150,
    double? space175,
    double? space200,
    double? space250,
    double? space300,
    double? space400,
    double? space450,
    double? space500,
    double? space600,
    double? space700,
    double? space800,
    double? space900,
  }) = _MeasurementThemeData.linear;

  /// `md.sys.measurement.space0`
  double get space0;

  /// `md.sys.measurement.space25`
  double get space25;

  /// `md.sys.measurement.space50`
  double get space50;

  /// `md.sys.measurement.space75`
  double get space75;

  /// `md.sys.measurement.space100`
  double get space100;

  /// `md.sys.measurement.space125`
  double get space125;

  /// `md.sys.measurement.space150`
  double get space150;

  /// `md.sys.measurement.space175`
  double get space175;

  /// `md.sys.measurement.space200`
  double get space200;

  /// `md.sys.measurement.space250`
  double get space250;

  /// `md.sys.measurement.space300`
  double get space300;

  /// `md.sys.measurement.space400`
  double get space400;

  /// `md.sys.measurement.space450`
  double get space450;

  /// `md.sys.measurement.space500`
  double get space500;

  /// `md.sys.measurement.space600`
  double get space600;

  /// `md.sys.measurement.space700`
  double get space700;

  /// `md.sys.measurement.space800`
  double get space800;

  /// `md.sys.measurement.space900`
  double get space900;

  MeasurementThemeData copyWith({
    double? space0,
    double? space25,
    double? space50,
    double? space75,
    double? space100,
    double? space125,
    double? space150,
    double? space175,
    double? space200,
    double? space250,
    double? space300,
    double? space400,
    double? space450,
    double? space500,
    double? space600,
    double? space700,
    double? space800,
    double? space900,
  }) =>
      space0 != null ||
          space25 != null ||
          space50 != null ||
          space75 != null ||
          space100 != null ||
          space125 != null ||
          space150 != null ||
          space175 != null ||
          space200 != null ||
          space250 != null ||
          space300 != null ||
          space400 != null ||
          space450 != null ||
          space500 != null ||
          space600 != null ||
          space700 != null ||
          space800 != null ||
          space900 != null
      ? .values(
          space0: space0 ?? this.space0,
          space25: space25 ?? this.space25,
          space50: space50 ?? this.space50,
          space75: space75 ?? this.space75,
          space100: space100 ?? this.space100,
          space125: space125 ?? this.space125,
          space150: space150 ?? this.space150,
          space175: space175 ?? this.space175,
          space200: space200 ?? this.space200,
          space250: space250 ?? this.space250,
          space300: space300 ?? this.space300,
          space400: space400 ?? this.space400,
          space450: space450 ?? this.space450,
          space500: space500 ?? this.space500,
          space600: space600 ?? this.space600,
          space700: space700 ?? this.space700,
          space800: space800 ?? this.space800,
          space900: space900 ?? this.space900,
        )
      : this;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DoubleProperty("space0", space0))
      ..add(DoubleProperty("space25", space25))
      ..add(DoubleProperty("space50", space50))
      ..add(DoubleProperty("space75", space75))
      ..add(DoubleProperty("space100", space100))
      ..add(DoubleProperty("space125", space125))
      ..add(DoubleProperty("space150", space150))
      ..add(DoubleProperty("space175", space175))
      ..add(DoubleProperty("space200", space200))
      ..add(DoubleProperty("space250", space250))
      ..add(DoubleProperty("space300", space300))
      ..add(DoubleProperty("space400", space400))
      ..add(DoubleProperty("space450", space450))
      ..add(DoubleProperty("space500", space500))
      ..add(DoubleProperty("space600", space600))
      ..add(DoubleProperty("space700", space700))
      ..add(DoubleProperty("space800", space800))
      ..add(DoubleProperty("space900", space900));
  }
}

final class const _MeasurementThemeData({
  @override required final double space0,
  @override required final double space25,
  @override required final double space50,
  @override required final double space75,
  @override required final double space100,
  @override required final double space125,
  @override required final double space150,
  @override required final double space175,
  @override required final double space200,
  @override required final double space250,
  @override required final double space300,
  @override required final double space400,
  @override required final double space450,
  @override required final double space500,
  @override required final double space600,
  @override required final double space700,
  @override required final double space800,
  @override required final double space900,
}) extends MeasurementThemeData {
  const new defaults({
    double space0 = 0.0,
    double space25 = 2.0,
    double space50 = 4.0,
    double space75 = 6.0,
    double space100 = 8.0,
    double space125 = 10.0,
    double space150 = 12.0,
    double space175 = 14.0,
    double space200 = 16.0,
    double space250 = 20.0,
    double space300 = 24.0,
    double space400 = 32.0,
    double space450 = 36.0,
    double space500 = 40.0,
    double space600 = 48.0,
    double space700 = 56.0,
    double space800 = 64.0,
    double space900 = 72.0,
  }) : this(
         space0: space0,
         space25: space25,
         space50: space50,
         space75: space75,
         space100: space100,
         space125: space125,
         space150: space150,
         space175: space175,
         space200: space200,
         space250: space250,
         space300: space300,
         space400: space400,
         space450: space450,
         space500: space500,
         space600: space600,
         space700: space700,
         space800: space800,
         space900: space900,
       );

  const new linear(
    double base, {
    double? space0,
    double? space25,
    double? space50,
    double? space75,
    double? space100,
    double? space125,
    double? space150,
    double? space175,
    double? space200,
    double? space250,
    double? space300,
    double? space400,
    double? space450,
    double? space500,
    double? space600,
    double? space700,
    double? space800,
    double? space900,
  }) : this(
         space0: space0 ?? base * 0.0,
         space25: space25 ?? base * 0.25,
         space50: space50 ?? base * 0.5,
         space75: space75 ?? base * 0.75,
         space100: space100 ?? base * 1.0,
         space125: space125 ?? base * 1.25,
         space150: space150 ?? base * 1.5,
         space175: space175 ?? base * 1.75,
         space200: space200 ?? base * 2.0,
         space250: space250 ?? base * 2.5,
         space300: space300 ?? base * 3.0,
         space400: space400 ?? base * 4.0,
         space450: space450 ?? base * 4.5,
         space500: space500 ?? base * 5.0,
         space600: space600 ?? base * 6.0,
         space700: space700 ?? base * 7.0,
         space800: space800 ?? base * 8.0,
         space900: space900 ?? base * 9.0,
       );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _MeasurementThemeData &&
          space0 == other.space0 &&
          space25 == other.space25 &&
          space50 == other.space50 &&
          space75 == other.space75 &&
          space100 == other.space100 &&
          space125 == other.space125 &&
          space150 == other.space150 &&
          space175 == other.space175 &&
          space200 == other.space200 &&
          space250 == other.space250 &&
          space300 == other.space300 &&
          space400 == other.space400 &&
          space450 == other.space450 &&
          space500 == other.space500 &&
          space600 == other.space600 &&
          space700 == other.space700 &&
          space800 == other.space800 &&
          space900 == other.space900;

  @override
  int get hashCode => Object.hash(
    space0,
    space25,
    space50,
    space75,
    space100,
    space125,
    space150,
    space175,
    space200,
    space250,
    space300,
    space400,
    space450,
    space500,
    space600,
    space700,
    space800,
    space900,
  );
}

class const MeasurementTheme({
  super.key,
  required final MeasurementThemeData data,
  required super.child,
}) extends InheritedTheme {
  @override
  bool updateShouldNotify(MeasurementTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      MeasurementTheme(data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<MeasurementThemeData>("data", data));
  }

  static MeasurementThemeData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MeasurementTheme>()?.data;

  static MeasurementThemeData of(BuildContext context) =>
      maybeOf(context) ?? const .defaults();
}
