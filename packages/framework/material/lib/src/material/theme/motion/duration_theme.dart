import 'package:material/src/material/flutter.dart';

@immutable
abstract class const DurationThemeData() with Diagnosticable {
  const factory values({
    Duration short1,
    Duration short2,
    Duration short3,
    Duration short4,
    Duration medium1,
    Duration medium2,
    Duration medium3,
    Duration medium4,
    Duration long1,
    Duration long2,
    Duration long3,
    Duration long4,
    Duration extraLong1,
    Duration extraLong2,
    Duration extraLong3,
    Duration extraLong4,
  }) = _DurationThemeData;

  /// `md.sys.motion.duration.short1`
  Duration get short1;

  /// `md.sys.motion.duration.short2`
  Duration get short2;

  /// `md.sys.motion.duration.short3`
  Duration get short3;

  /// `md.sys.motion.duration.short4`
  Duration get short4;

  /// `md.sys.motion.duration.medium1`
  Duration get medium1;

  /// `md.sys.motion.duration.medium2`
  Duration get medium2;

  /// `md.sys.motion.duration.medium3`
  Duration get medium3;

  /// `md.sys.motion.duration.medium4`
  Duration get medium4;

  /// `md.sys.motion.duration.long1`
  Duration get long1;

  /// `md.sys.motion.duration.long2`
  Duration get long2;

  /// `md.sys.motion.duration.long3`
  Duration get long3;

  /// `md.sys.motion.duration.long4`
  Duration get long4;

  /// `md.sys.motion.duration.extra-long1`
  Duration get extraLong1;

  /// `md.sys.motion.duration.extra-long2`
  Duration get extraLong2;

  /// `md.sys.motion.duration.extra-long3`
  Duration get extraLong3;

  /// `md.sys.motion.duration.extra-long4`
  Duration get extraLong4;

  DurationThemeData copyWith({
    Duration? short1,
    Duration? short2,
    Duration? short3,
    Duration? short4,
    Duration? medium1,
    Duration? medium2,
    Duration? medium3,
    Duration? medium4,
    Duration? long1,
    Duration? long2,
    Duration? long3,
    Duration? long4,
    Duration? extraLong1,
    Duration? extraLong2,
    Duration? extraLong3,
    Duration? extraLong4,
  }) =>
      short1 != null ||
          short2 != null ||
          short3 != null ||
          short4 != null ||
          medium1 != null ||
          medium2 != null ||
          medium3 != null ||
          medium4 != null ||
          long1 != null ||
          long2 != null ||
          long3 != null ||
          long4 != null ||
          extraLong1 != null ||
          extraLong2 != null ||
          extraLong3 != null ||
          extraLong4 != null
      ? .values(
          short1: short1 ?? this.short1,
          short2: short2 ?? this.short2,
          short3: short3 ?? this.short3,
          short4: short4 ?? this.short4,
          medium1: medium1 ?? this.medium1,
          medium2: medium2 ?? this.medium2,
          medium3: medium3 ?? this.medium3,
          medium4: medium4 ?? this.medium4,
          long1: long1 ?? this.long1,
          long2: long2 ?? this.long2,
          long3: long3 ?? this.long3,
          long4: long4 ?? this.long4,
          extraLong1: extraLong1 ?? this.extraLong1,
          extraLong2: extraLong2 ?? this.extraLong2,
          extraLong3: extraLong3 ?? this.extraLong3,
          extraLong4: extraLong4 ?? this.extraLong4,
        )
      : this;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<Duration>("short1", short1))
      ..add(DiagnosticsProperty<Duration>("short2", short2))
      ..add(DiagnosticsProperty<Duration>("short3", short3))
      ..add(DiagnosticsProperty<Duration>("short4", short4))
      ..add(DiagnosticsProperty<Duration>("medium1", medium1))
      ..add(DiagnosticsProperty<Duration>("medium2", medium2))
      ..add(DiagnosticsProperty<Duration>("medium3", medium3))
      ..add(DiagnosticsProperty<Duration>("medium4", medium4))
      ..add(DiagnosticsProperty<Duration>("long1", long1))
      ..add(DiagnosticsProperty<Duration>("long2", long2))
      ..add(DiagnosticsProperty<Duration>("long3", long3))
      ..add(DiagnosticsProperty<Duration>("long4", long4))
      ..add(DiagnosticsProperty<Duration>("extraLong1", extraLong1))
      ..add(DiagnosticsProperty<Duration>("extraLong2", extraLong2))
      ..add(DiagnosticsProperty<Duration>("extraLong3", extraLong3))
      ..add(DiagnosticsProperty<Duration>("extraLong4", extraLong4));
  }
}

final class const _DurationThemeData({
  @override final Duration short1 = const .new(milliseconds: 50),
  @override final Duration short2 = const .new(milliseconds: 100),
  @override final Duration short3 = const .new(milliseconds: 150),
  @override final Duration short4 = const .new(milliseconds: 200),
  @override final Duration medium1 = const .new(milliseconds: 250),
  @override final Duration medium2 = const .new(milliseconds: 300),
  @override final Duration medium3 = const .new(milliseconds: 350),
  @override final Duration medium4 = const .new(milliseconds: 400),
  @override final Duration long1 = const .new(milliseconds: 450),
  @override final Duration long2 = const .new(milliseconds: 500),
  @override final Duration long3 = const .new(milliseconds: 550),
  @override final Duration long4 = const .new(milliseconds: 600),
  @override final Duration extraLong1 = const .new(milliseconds: 700),
  @override final Duration extraLong2 = const .new(milliseconds: 800),
  @override final Duration extraLong3 = const .new(milliseconds: 900),
  @override final Duration extraLong4 = const .new(milliseconds: 1000),
}) extends DurationThemeData {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DurationThemeData &&
          short1 == other.short1 &&
          short2 == other.short2 &&
          short3 == other.short3 &&
          short4 == other.short4 &&
          medium1 == other.medium1 &&
          medium2 == other.medium2 &&
          medium3 == other.medium3 &&
          medium4 == other.medium4 &&
          long1 == other.long1 &&
          long2 == other.long2 &&
          long3 == other.long3 &&
          long4 == other.long4 &&
          extraLong1 == other.extraLong1 &&
          extraLong2 == other.extraLong2 &&
          extraLong3 == other.extraLong3 &&
          extraLong4 == other.extraLong4;

  @override
  int get hashCode => Object.hash(
    short1,
    short2,
    short3,
    short4,
    medium1,
    medium2,
    medium3,
    medium4,
    long1,
    long2,
    long3,
    long4,
    extraLong1,
    extraLong2,
    extraLong3,
    extraLong4,
  );
}

class const DurationTheme({
  super.key,
  required final DurationThemeData data,
  required super.child,
}) extends InheritedTheme {
  @override
  bool updateShouldNotify(DurationTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      DurationTheme(data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<DurationThemeData>("data", data));
  }

  static DurationThemeData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DurationTheme>()?.data;

  static DurationThemeData of(BuildContext context) =>
      maybeOf(context) ?? const .values();
}
