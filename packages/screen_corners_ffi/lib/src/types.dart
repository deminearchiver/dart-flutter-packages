import 'dart:ui' show DisplayCornerRadii;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

@immutable
abstract class const ScreenCornersDataPartial() with Diagnosticable {
  const factory from({
    double? topLeft,
    double? topRight,
    double? bottomLeft,
    double? bottomRight,
  }) = _ScreenCornersDataPartial;

  double? get topLeft;

  double? get topRight;

  double? get bottomLeft;

  double? get bottomRight;

  ScreenCornersDataPartial copyWith({
    double? topLeft,
    double? topRight,
    double? bottomLeft,
    double? bottomRight,
  }) =>
      topLeft != null ||
          topRight != null ||
          bottomLeft != null ||
          bottomRight != null
      ? ScreenCornersDataPartial.from(
          topLeft: topLeft ?? this.topLeft,
          topRight: topRight ?? this.topRight,
          bottomLeft: bottomLeft ?? this.bottomLeft,
          bottomRight: bottomRight ?? this.bottomRight,
        )
      : this;

  ScreenCornersDataPartial merge(ScreenCornersDataPartial? other) =>
      other != null
      ? copyWith(
          topLeft: other.topLeft,
          topRight: other.topRight,
          bottomLeft: other.bottomLeft,
          bottomRight: other.bottomRight,
        )
      : this;

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DoubleProperty("topLeft", topLeft, defaultValue: null))
      ..add(DoubleProperty("topRight", topRight, defaultValue: null))
      ..add(DoubleProperty("bottomLeft", bottomLeft, defaultValue: null))
      ..add(DoubleProperty("bottomRight", bottomRight, defaultValue: null));
  }
}

class const _ScreenCornersDataPartial({
  @override final double? topLeft,
  @override final double? topRight,
  @override final double? bottomLeft,
  @override final double? bottomRight,
}) extends ScreenCornersDataPartial {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ScreenCornersDataPartial &&
          topLeft == other.topLeft &&
          topRight == other.topRight &&
          bottomLeft == other.bottomLeft &&
          bottomRight == other.bottomRight;

  @override
  int get hashCode => Object.hash(topLeft, topRight, bottomLeft, bottomRight);
}

@Deprecated("Use DisplayCornerRadii or BorderRadius instead.")
abstract class const ScreenCornersData() extends ScreenCornersDataPartial {
  @Deprecated("Use DisplayCornerRadii or BorderRadius instead.")
  this;

  @Deprecated("Use DisplayCornerRadii or BorderRadius instead.")
  const factory from({
    double topLeft,
    double topRight,
    double bottomLeft,
    double bottomRight,
  }) = _ScreenCornersData;

  @Deprecated("Use DisplayCornerRadii directly instead.")
  factory fromDisplayCornerRadii(DisplayCornerRadii displayCornerRadii) =>
      .from(
        topLeft: displayCornerRadii.topLeft,
        topRight: displayCornerRadii.topRight,
        bottomLeft: displayCornerRadii.bottomLeft,
        bottomRight: displayCornerRadii.bottomRight,
      );

  @Deprecated("Use BorderRadius directly instead.")
  factory fromBorderRadius(BorderRadius borderRadius) {
    assert(
      borderRadius.topLeft.x == borderRadius.topLeft.y,
      "BorderRadius.topLeft must be circular.",
    );
    assert(
      borderRadius.topRight.x == borderRadius.topRight.y,
      "BorderRadius.topRight must be circular.",
    );
    assert(
      borderRadius.bottomLeft.x == borderRadius.bottomLeft.y,
      "BorderRadius.bottomLeft must be circular.",
    );
    assert(
      borderRadius.bottomRight.x == borderRadius.bottomRight.y,
      "BorderRadius.bottomRight must be circular.",
    );
    return .from(
      topLeft: borderRadius.topLeft.x,
      topRight: borderRadius.topRight.x,
      bottomLeft: borderRadius.bottomLeft.x,
      bottomRight: borderRadius.bottomRight.x,
    );
  }

  @override
  double get topLeft;

  @override
  double get topRight;

  @override
  double get bottomLeft;

  @override
  double get bottomRight;

  @override
  ScreenCornersData copyWith({
    double? topLeft,
    double? topRight,
    double? bottomLeft,
    double? bottomRight,
  }) =>
      topLeft != null ||
          topRight != null ||
          bottomLeft != null ||
          bottomRight != null
      ? ScreenCornersData.from(
          topLeft: topLeft ?? this.topLeft,
          topRight: topRight ?? this.topRight,
          bottomLeft: bottomLeft ?? this.bottomLeft,
          bottomRight: bottomRight ?? this.bottomRight,
        )
      : this;

  @override
  ScreenCornersData merge(ScreenCornersDataPartial? other) => other != null
      ? copyWith(
          topLeft: other.topLeft,
          topRight: other.topRight,
          bottomLeft: other.bottomLeft,
          bottomRight: other.bottomRight,
        )
      : this;

  BorderRadius toBorderRadius() => BorderRadius.only(
    topLeft: Radius.circular(topLeft),
    topRight: Radius.circular(topRight),
    bottomLeft: Radius.circular(bottomLeft),
    bottomRight: Radius.circular(bottomRight),
  );

  RRect toRRect(Rect rect) => toBorderRadius().toRRect(rect);

  RSuperellipse toRSuperellipse(Rect rect) =>
      toBorderRadius().toRSuperellipse(rect);

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DoubleProperty("topLeft", topLeft))
      ..add(DoubleProperty("topRight", topRight))
      ..add(DoubleProperty("bottomLeft", bottomLeft))
      ..add(DoubleProperty("bottomRight", bottomRight));
  }
}

class const _ScreenCornersData({
  @override final double topLeft = 0.0,
  @override final double topRight = 0.0,
  @override final double bottomLeft = 0.0,
  @override final double bottomRight = 0.0,
}) extends ScreenCornersData {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ScreenCornersData &&
          topLeft == other.topLeft &&
          topRight == other.topRight &&
          bottomLeft == other.bottomLeft &&
          bottomRight == other.bottomRight;

  @override
  int get hashCode => Object.hash(topLeft, topRight, bottomLeft, bottomRight);
}
