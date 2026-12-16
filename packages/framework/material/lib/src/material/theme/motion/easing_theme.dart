import 'package:material/src/material/flutter.dart';

final class const _Linear({final String? debugLabel}) extends Curve {
  @override
  double transformInternal(double t) => t;

  @override
  String toString() =>
      "Curve(" // TODO: decide on the wording here
      "${debugLabel != null ? "\"$debugLabel\"" : ""}"
      ")";
}

final class const _Cubic(
  super.a,
  super.b,
  super.c,
  super.d, {
  final String? debugLabel,
}) extends Cubic {
  @override
  String toString() =>
      "Curve(" // TODO: decide if this should say "Curve" or "Cubic"
      "${debugLabel != null ? "\"$debugLabel\"; " : ""}"
      "$a, $b, $c, $d"
      ")";
}

final class const _ThreePointCubic(
  super.a1,
  super.b1,
  super.midpoint,
  super.a2,
  super.b2, {
  final String? debugLabel,
}) extends ThreePointCubic {
  @override
  String toString() =>
      "Curve(" // TODO: decide if this should say "Curve" or "ThreePointCubic"
      "${debugLabel != null ? "\"$debugLabel\"; " : ""}"
      "(${a1.dx}, ${a1.dy}), "
      "(${b1.dx}, ${b1.dy}), "
      "(${midpoint.dx}, ${midpoint.dy}), "
      "(${a2.dx}, ${a2.dy}), "
      "(${b2.dx}, ${b2.dy})"
      ")";
}

@immutable
abstract class const EasingThemeData() with Diagnosticable {
  const factory values({
    Curve emphasized,
    Curve emphasizedAccelerate,
    Curve emphasizedDecelerate,
    Curve standard,
    Curve standardAccelerate,
    Curve standardDecelerate,
    Curve legacy,
    Curve legacyAccelerate,
    Curve legacyDecelerate,
    Curve linear,
  }) = _EasingThemeData;

  /// `md.sys.motion.easing.emphasized`
  Curve get emphasized;

  /// `md.sys.motion.easing.emphasized.accelerate`
  Curve get emphasizedAccelerate;

  /// `md.sys.motion.easing.emphasized.decelerate`
  Curve get emphasizedDecelerate;

  /// `md.sys.motion.easing.standard`
  Curve get standard;

  /// `md.sys.motion.easing.standard.accelerate`
  Curve get standardAccelerate;

  /// `md.sys.motion.easing.standard.decelerate`
  Curve get standardDecelerate;

  /// `md.sys.motion.easing.legacy`
  Curve get legacy;

  /// `md.sys.motion.easing.legacy.accelerate`
  Curve get legacyAccelerate;

  /// `md.sys.motion.easing.legacy.decelerate`
  Curve get legacyDecelerate;

  /// `md.sys.motion.easing.linear`
  Curve get linear;

  EasingThemeData copyWith({
    Curve? emphasized,
    Curve? emphasizedAccelerate,
    Curve? emphasizedDecelerate,
    Curve? standard,
    Curve? standardAccelerate,
    Curve? standardDecelerate,
    Curve? legacy,
    Curve? legacyAccelerate,
    Curve? legacyDecelerate,
    Curve? linear,
  }) =>
      emphasized != null ||
          emphasizedAccelerate != null ||
          emphasizedDecelerate != null ||
          standard != null ||
          standardAccelerate != null ||
          standardDecelerate != null ||
          legacy != null ||
          legacyAccelerate != null ||
          legacyDecelerate != null ||
          linear != null
      ? .values(
          emphasized: emphasized ?? this.emphasized,
          emphasizedAccelerate:
              emphasizedAccelerate ?? this.emphasizedAccelerate,
          emphasizedDecelerate:
              emphasizedDecelerate ?? this.emphasizedDecelerate,
          standard: standard ?? this.standard,
          standardAccelerate: standardAccelerate ?? this.standardAccelerate,
          standardDecelerate: standardDecelerate ?? this.standardDecelerate,
          legacy: legacy ?? this.legacy,
          legacyAccelerate: legacyAccelerate ?? this.legacyAccelerate,
          legacyDecelerate: legacyDecelerate ?? this.legacyDecelerate,
          linear: linear ?? this.linear,
        )
      : this;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<Curve>("emphasized", emphasized))
      ..add(
        DiagnosticsProperty<Curve>(
          "emphasizedAccelerate",
          emphasizedAccelerate,
        ),
      )
      ..add(
        DiagnosticsProperty<Curve>(
          "emphasizedDecelerate",
          emphasizedDecelerate,
        ),
      )
      ..add(DiagnosticsProperty<Curve>("standard", standard))
      ..add(
        DiagnosticsProperty<Curve>("standardAccelerate", standardAccelerate),
      )
      ..add(
        DiagnosticsProperty<Curve>("standardDecelerate", standardDecelerate),
      )
      ..add(DiagnosticsProperty<Curve>("legacy", legacy))
      ..add(DiagnosticsProperty<Curve>("legacyAccelerate", legacyAccelerate))
      ..add(DiagnosticsProperty<Curve>("legacyDecelerate", legacyDecelerate))
      ..add(DiagnosticsProperty<Curve>("linear", linear));
  }
}

final class const _EasingThemeData({
  @override
  final Curve emphasized = const _ThreePointCubic(
    Offset(0.05, 0),
    Offset(0.133333, 0.06),
    Offset(0.166666, 0.4),
    Offset(0.208333, 0.82),
    Offset(0.25, 1),
    debugLabel: "md.sys.motion.easing.emphasized",
  ),
  @override
  final Curve emphasizedAccelerate = const _Cubic(
    0.3,
    0.0,
    0.8,
    0.15,
    debugLabel: "md.sys.motion.easing.emphasized.accelerate",
  ),
  @override
  final Curve emphasizedDecelerate = const _Cubic(
    0.05,
    0.7,
    0.1,
    1.0,
    debugLabel: "md.sys.motion.easing.emphasized.decelerate",
  ),
  @override
  final Curve standard = const _Cubic(
    0.2,
    0.0,
    0.0,
    1.0,
    debugLabel: "md.sys.motion.easing.standard",
  ),
  @override
  final Curve standardAccelerate = const _Cubic(
    0.3,
    0.0,
    1.0,
    1.0,
    debugLabel: "md.sys.motion.easing.standard.accelerate",
  ),
  @override
  final Curve standardDecelerate = const _Cubic(
    0.0,
    0.0,
    0.0,
    1.0,
    debugLabel: "md.sys.motion.easing.standard.decelerate",
  ),
  @override
  final Curve legacy = const _Cubic(
    0.4,
    0.0,
    0.2,
    1.0,
    debugLabel: "md.sys.motion.easing.legacy",
  ),
  @override
  final Curve legacyAccelerate = const _Cubic(
    0.4,
    0.0,
    1.0,
    1.0,
    debugLabel: "md.sys.motion.easing.legacy.accelerate",
  ),
  @override
  final Curve legacyDecelerate = const _Cubic(
    0.0,
    0.0,
    0.2,
    1.0,
    debugLabel: "md.sys.motion.easing.legacy.decelerate",
  ),
  @override
  final Curve linear = const _Linear(debugLabel: "md.sys.motion.easing.linear"),
}) extends EasingThemeData {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _EasingThemeData &&
          emphasized == other.emphasized &&
          emphasizedAccelerate == other.emphasizedAccelerate &&
          emphasizedDecelerate == other.emphasizedDecelerate &&
          standard == other.standard &&
          standardAccelerate == other.standardAccelerate &&
          standardDecelerate == other.standardDecelerate &&
          legacy == other.legacy &&
          legacyAccelerate == other.legacyAccelerate &&
          legacyDecelerate == other.legacyDecelerate &&
          linear == other.linear;

  @override
  int get hashCode => Object.hash(
    emphasized,
    emphasizedAccelerate,
    emphasizedDecelerate,
    standard,
    standardAccelerate,
    standardDecelerate,
    legacy,
    legacyAccelerate,
    legacyDecelerate,
    linear,
  );
}

class const EasingTheme({
  super.key,
  required final EasingThemeData data,
  required super.child,
}) extends InheritedTheme {
  @override
  bool updateShouldNotify(EasingTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) =>
      EasingTheme(data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<EasingThemeData>("data", data));
  }

  static EasingThemeData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<EasingTheme>()?.data;

  static EasingThemeData of(BuildContext context) =>
      maybeOf(context) ?? const .values();
}
