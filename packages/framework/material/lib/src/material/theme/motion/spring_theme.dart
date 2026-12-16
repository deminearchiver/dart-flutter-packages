import 'dart:math' as math;

import 'package:material/src/material/flutter.dart';

@immutable
final class const _Spring({
  @override required final double stiffness,
  @override required final double damping,
  required final double dampingRatio,
  final String? debugLabel,
}) implements SpringDescription {
  @override
  double get mass => 1.0;

  @override
  Duration get duration {
    final durationInSeconds = math.sqrt((4.0 * math.pi * math.pi) / stiffness);
    final milliseconds = (durationInSeconds * Duration.millisecondsPerSecond)
        .round();
    return Duration(milliseconds: milliseconds);
  }

  @override
  double get bounce =>
      dampingRatio < 1.0 ? (1.0 - dampingRatio) : ((1.0 / dampingRatio) - 1.0);

  @override
  String toString() =>
      "SpringDescription("
      "${debugLabel != null ? "\"$debugLabel\"; " : ""}"
      "stiffness: $stiffness, "
      "dampingRatio: $dampingRatio"
      ")";
}

@immutable
abstract class const SpringThemeData() with Diagnosticable {
  const factory values({
    required SpringDescription fastSpatial,
    required SpringDescription fastEffects,
    required SpringDescription defaultSpatial,
    required SpringDescription defaultEffects,
    required SpringDescription slowSpatial,
    required SpringDescription slowEffects,
  }) = _SpringThemeData;

  const factory defaultsStandard({
    SpringDescription fastSpatial,
    SpringDescription fastEffects,
    SpringDescription defaultSpatial,
    SpringDescription defaultEffects,
    SpringDescription slowSpatial,
    SpringDescription slowEffects,
  }) = _SpringThemeData.defaultsStandard;

  const factory defaultsExpressive({
    SpringDescription fastSpatial,
    SpringDescription fastEffects,
    SpringDescription defaultSpatial,
    SpringDescription defaultEffects,
    SpringDescription slowSpatial,
    SpringDescription slowEffects,
  }) = _SpringThemeData.defaultsExpressive;

  /// `md.sys.motion.spring.fast.spatial`
  SpringDescription get fastSpatial;

  /// `md.sys.motion.spring.fast.effects`
  SpringDescription get fastEffects;

  /// `md.sys.motion.spring.default.spatial`
  SpringDescription get defaultSpatial;

  /// `md.sys.motion.spring.default.effects`
  SpringDescription get defaultEffects;

  /// `md.sys.motion.spring.slow.spatial`
  SpringDescription get slowSpatial;

  /// `md.sys.motion.spring.slow.effects`
  SpringDescription get slowEffects;

  SpringThemeData copyWith({
    SpringDescription? fastSpatial,
    SpringDescription? fastEffects,
    SpringDescription? defaultSpatial,
    SpringDescription? defaultEffects,
    SpringDescription? slowSpatial,
    SpringDescription? slowEffects,
  }) =>
      fastSpatial != null ||
          fastEffects != null ||
          defaultSpatial != null ||
          defaultEffects != null ||
          slowSpatial != null ||
          slowEffects != null
      ? .values(
          fastSpatial: fastSpatial ?? this.fastSpatial,
          fastEffects: fastEffects ?? this.fastEffects,
          defaultSpatial: defaultSpatial ?? this.defaultSpatial,
          defaultEffects: defaultEffects ?? this.defaultEffects,
          slowSpatial: slowSpatial ?? this.slowSpatial,
          slowEffects: slowEffects ?? this.slowEffects,
        )
      : this;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<SpringDescription>("fastSpatial", fastSpatial))
      ..add(DiagnosticsProperty<SpringDescription>("fastEffects", fastEffects))
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "defaultSpatial",
          defaultSpatial,
        ),
      )
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "defaultEffects",
          defaultEffects,
        ),
      )
      ..add(DiagnosticsProperty<SpringDescription>("slowSpatial", slowSpatial))
      ..add(DiagnosticsProperty<SpringDescription>("slowEffects", slowEffects));
  }
}

final class const _SpringThemeData({
  @override required final SpringDescription fastSpatial,
  @override required final SpringDescription fastEffects,
  @override required final SpringDescription defaultSpatial,
  @override required final SpringDescription defaultEffects,
  @override required final SpringDescription slowSpatial,
  @override required final SpringDescription slowEffects,
}) extends SpringThemeData {
  const new defaultsStandard({
    SpringDescription fastSpatial = const _Spring(
      stiffness: 1400.0,
      damping: 67.34983296193096,
      dampingRatio: 0.9,
      debugLabel: "md.sys.motion.spring.fast.spatial (standard)",
    ),
    SpringDescription fastEffects = const _Spring(
      stiffness: 3800.0,
      damping: 123.28828005937953,
      dampingRatio: 1.0,
      debugLabel: "md.sys.motion.spring.fast.effects (standard)",
    ),
    SpringDescription defaultSpatial = const _Spring(
      stiffness: 700.0,
      damping: 47.62352359916263,
      dampingRatio: 0.9,
      debugLabel: "md.sys.motion.spring.default.spatial (standard)",
    ),
    SpringDescription defaultEffects = const _Spring(
      stiffness: 1600.0,
      damping: 80.0,
      dampingRatio: 1.0,
      debugLabel: "md.sys.motion.spring.default.effects (standard)",
    ),
    SpringDescription slowSpatial = const _Spring(
      stiffness: 300.0,
      damping: 31.176914536239796,
      dampingRatio: 0.9,
      debugLabel: "md.sys.motion.spring.slow.spatial (standard)",
    ),
    SpringDescription slowEffects = const _Spring(
      stiffness: 800.0,
      damping: 56.568542494923804,
      dampingRatio: 1.0,
      debugLabel: "md.sys.motion.spring.slow.effects (standard)",
    ),
  }) : this(
         fastSpatial: fastSpatial,
         fastEffects: fastEffects,
         defaultSpatial: defaultSpatial,
         defaultEffects: defaultEffects,
         slowSpatial: slowSpatial,
         slowEffects: slowEffects,
       );

  const new defaultsExpressive({
    SpringDescription fastSpatial = const _Spring(
      stiffness: 800.0,
      damping: 33.94112549695428,
      dampingRatio: 0.6,
      debugLabel: "md.sys.motion.spring.fast.spatial (expressive)",
    ),
    SpringDescription fastEffects = const _Spring(
      stiffness: 3800.0,
      damping: 123.28828005937953,
      dampingRatio: 1.0,
      debugLabel: "md.sys.motion.spring.fast.effects (expressive)",
    ),
    SpringDescription defaultSpatial = const _Spring(
      stiffness: 380.0,
      damping: 31.189741903388683,
      dampingRatio: 0.8,
      debugLabel: "md.sys.motion.spring.default.spatial (expressive)",
    ),
    SpringDescription defaultEffects = const _Spring(
      stiffness: 1600.0,
      damping: 80.0,
      dampingRatio: 1.0,
      debugLabel: "md.sys.motion.spring.default.effects (expressive)",
    ),
    SpringDescription slowSpatial = const _Spring(
      stiffness: 200.0,
      damping: 22.627416997969522,
      dampingRatio: 0.8,
      debugLabel: "md.sys.motion.spring.slow.spatial (expressive)",
    ),
    SpringDescription slowEffects = const _Spring(
      stiffness: 800.0,
      damping: 56.568542494923804,
      dampingRatio: 1.0,
      debugLabel: "md.sys.motion.spring.slow.effects (expressive)",
    ),
  }) : this(
         fastSpatial: fastSpatial,
         fastEffects: fastEffects,
         defaultSpatial: defaultSpatial,
         defaultEffects: defaultEffects,
         slowSpatial: slowSpatial,
         slowEffects: slowEffects,
       );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _SpringThemeData &&
          fastSpatial == other.fastSpatial &&
          fastEffects == other.fastEffects &&
          defaultSpatial == other.defaultSpatial &&
          defaultEffects == other.defaultEffects &&
          slowSpatial == other.slowSpatial &&
          slowEffects == other.slowEffects;

  @override
  int get hashCode => Object.hash(
    fastSpatial,
    fastEffects,
    defaultSpatial,
    defaultEffects,
    slowSpatial,
    slowEffects,
  );
}

class const SpringTheme({
  super.key,
  required final SpringThemeData data,
  required super.child,
}) extends InheritedTheme {
  @override
  bool updateShouldNotify(SpringTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      SpringTheme(data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<SpringThemeData>("data", data));
  }

  static SpringThemeData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SpringTheme>()?.data;

  static SpringThemeData of(BuildContext context) =>
      maybeOf(context) ?? const .defaultsStandard();
}
