import 'package:material/src/material/flutter.dart';

abstract class const SpringThemeDataPartial() with Diagnosticable {
  const factory from({
    SpringDescription? fastSpatial,
    SpringDescription? fastEffects,
    SpringDescription? defaultSpatial,
    SpringDescription? defaultEffects,
    SpringDescription? slowSpatial,
    SpringDescription? slowEffects,
  }) = _SpringThemeDataPartial;

  SpringDescription? get fastSpatial;

  SpringDescription? get fastEffects;

  SpringDescription? get defaultSpatial;

  SpringDescription? get defaultEffects;

  SpringDescription? get slowSpatial;

  SpringDescription? get slowEffects;

  SpringThemeDataPartial copy() => copyWith();

  SpringThemeDataPartial copyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) => .from(
    fastSpatial: fastSpatial ?? this.fastSpatial,
    fastEffects: fastEffects ?? this.fastEffects,
    defaultSpatial: defaultSpatial ?? this.defaultSpatial,
    defaultEffects: defaultEffects ?? this.defaultEffects,
    slowSpatial: slowSpatial ?? this.slowSpatial,
    slowEffects: slowEffects ?? this.slowEffects,
  );

  SpringThemeDataPartial maybeCopyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) =>
      fastSpatial != null ||
          fastEffects != null ||
          defaultSpatial != null ||
          defaultEffects != null ||
          slowSpatial != null ||
          slowEffects != null
      ? copyWith(
          fastSpatial: fastSpatial,
          fastEffects: fastEffects,
          defaultSpatial: defaultSpatial,
          defaultEffects: defaultEffects,
          slowSpatial: slowSpatial,
          slowEffects: slowEffects,
        )
      : this;

  SpringThemeDataPartial merge(SpringThemeDataPartial? other) => other != null
      ? copyWith(
          fastSpatial: other.fastSpatial,
          fastEffects: other.fastEffects,
          defaultSpatial: other.defaultSpatial,
          defaultEffects: other.defaultEffects,
          slowSpatial: other.slowSpatial,
          slowEffects: other.slowEffects,
        )
      : copy();

  SpringThemeDataPartial maybeMerge(SpringThemeDataPartial? other) =>
      other != null
      ? maybeCopyWith(
          fastSpatial: other.fastSpatial,
          fastEffects: other.fastEffects,
          defaultSpatial: other.defaultSpatial,
          defaultEffects: other.defaultEffects,
          slowSpatial: other.slowSpatial,
          slowEffects: other.slowEffects,
        )
      : this;

  bool get isEmpty =>
      fastSpatial == null ||
      fastEffects == null ||
      defaultSpatial == null ||
      defaultEffects == null ||
      slowSpatial == null ||
      slowEffects == null;

  bool get isNotEmpty => !isEmpty;

  bool get isConcrete =>
      fastSpatial != null &&
      fastEffects != null &&
      defaultSpatial != null &&
      defaultEffects != null &&
      slowSpatial != null &&
      slowEffects != null;

  SpringThemeData? get asConcrete =>
      isConcrete ? _SpringThemeDataPartialAsConcrete(this) : null;

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "fastSpatial",
          fastSpatial,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "fastEffects",
          fastEffects,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "defaultSpatial",
          defaultSpatial,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "defaultEffects",
          defaultEffects,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "slowSpatial",
          slowSpatial,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<SpringDescription>(
          "slowEffects",
          slowEffects,
          defaultValue: null,
        ),
      );
  }
}

final class const _SpringThemeDataPartial({
  @override final SpringDescription? fastSpatial,
  @override final SpringDescription? fastEffects,
  @override final SpringDescription? defaultSpatial,
  @override final SpringDescription? defaultEffects,
  @override final SpringDescription? slowSpatial,
  @override final SpringDescription? slowEffects,
}) extends SpringThemeDataPartial {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _SpringThemeDataPartial &&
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

final class _SpringThemeDataPartialAsConcrete(
  final SpringThemeDataPartial _value,
) extends SpringThemeData {
  this : assert(_value.isConcrete);

  @override
  SpringDescription get fastSpatial => _value.fastSpatial!;

  @override
  SpringDescription get fastEffects => _value.fastEffects!;

  @override
  SpringDescription get defaultSpatial => _value.defaultSpatial!;

  @override
  SpringDescription get defaultEffects => _value.defaultEffects!;

  @override
  SpringDescription get slowSpatial => _value.slowSpatial!;

  @override
  SpringDescription get slowEffects => _value.slowEffects!;

  @override
  SpringThemeData copyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) => _SpringThemeDataPartialAsConcrete(
    _value.copyWith(
      fastSpatial: fastSpatial,
      fastEffects: fastEffects,
      defaultSpatial: defaultSpatial,
      defaultEffects: defaultEffects,
      slowSpatial: slowSpatial,
      slowEffects: slowEffects,
    ),
  );

  @override
  SpringThemeData maybeCopyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) =>
      fastSpatial != null &&
          fastEffects != null &&
          defaultSpatial != null &&
          defaultEffects != null &&
          slowSpatial != null &&
          slowEffects != null
      ? .from(
          fastSpatial: fastSpatial,
          fastEffects: fastEffects,
          defaultSpatial: defaultSpatial,
          defaultEffects: defaultEffects,
          slowSpatial: slowSpatial,
          slowEffects: slowEffects,
        )
      : fastSpatial != null ||
            fastEffects != null ||
            defaultSpatial != null ||
            defaultEffects != null ||
            slowSpatial != null ||
            slowEffects != null
      ? copyWith(
          fastSpatial: fastSpatial,
          fastEffects: fastEffects,
          defaultSpatial: defaultSpatial,
          defaultEffects: defaultEffects,
          slowSpatial: slowSpatial,
          slowEffects: slowEffects,
        )
      : this;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _SpringThemeDataPartialAsConcrete && _value == other._value;

  @override
  int get hashCode => _value.hashCode;
}

abstract class const SpringThemeData() extends SpringThemeDataPartial {
  const factory from({
    required SpringDescription fastSpatial,
    required SpringDescription fastEffects,
    required SpringDescription defaultSpatial,
    required SpringDescription defaultEffects,
    required SpringDescription slowSpatial,
    required SpringDescription slowEffects,
  }) = _SpringThemeData;

  const factory defaultsStandard({SpringThemeDataPartial? overrides}) =
      _SpringThemeDataStandardDefaults;

  const factory defaultsExpressive({SpringThemeDataPartial? overrides}) =
      _SpringThemeDataExpressiveDefaults;

  @override
  SpringDescription get fastSpatial;

  @override
  SpringDescription get fastEffects;

  @override
  SpringDescription get defaultSpatial;

  @override
  SpringDescription get defaultEffects;

  @override
  SpringDescription get slowSpatial;

  @override
  SpringDescription get slowEffects;

  @override
  SpringThemeData copy() => copyWith();

  @override
  SpringThemeData copyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) => .from(
    fastSpatial: fastSpatial ?? this.fastSpatial,
    fastEffects: fastEffects ?? this.fastEffects,
    defaultSpatial: defaultSpatial ?? this.defaultSpatial,
    defaultEffects: defaultEffects ?? this.defaultEffects,
    slowSpatial: slowSpatial ?? this.slowSpatial,
    slowEffects: slowEffects ?? this.slowEffects,
  );

  @override
  SpringThemeData maybeCopyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) =>
      fastSpatial != null ||
          fastEffects != null ||
          defaultSpatial != null ||
          defaultEffects != null ||
          slowSpatial != null ||
          slowEffects != null
      ? copyWith(
          fastSpatial: fastSpatial,
          fastEffects: fastEffects,
          defaultSpatial: defaultSpatial,
          defaultEffects: defaultEffects,
          slowSpatial: slowSpatial,
          slowEffects: slowEffects,
        )
      : this;

  @override
  SpringThemeData merge(SpringThemeDataPartial? other) => other != null
      ? copyWith(
          fastSpatial: other.fastSpatial,
          fastEffects: other.fastEffects,
          defaultSpatial: other.defaultSpatial,
          defaultEffects: other.defaultEffects,
          slowSpatial: other.slowSpatial,
          slowEffects: other.slowEffects,
        )
      : copy();

  @override
  SpringThemeData maybeMerge(SpringThemeDataPartial? other) => other != null
      ? maybeCopyWith(
          fastSpatial: other.fastSpatial,
          fastEffects: other.fastEffects,
          defaultSpatial: other.defaultSpatial,
          defaultEffects: other.defaultEffects,
          slowSpatial: other.slowSpatial,
          slowEffects: other.slowEffects,
        )
      : this;

  @override
  bool get isEmpty => false;

  @override
  bool get isNotEmpty => true;

  @override
  bool get isConcrete => true;

  @override
  SpringThemeData get asConcrete => this;

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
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

mixin _SpringThemeDataDefaultsMixin<T extends _SpringThemeDataDefaultsMixin<T>>
    on SpringThemeData {
  SpringThemeDataPartial get _overrides;

  SpringDescription get _fastSpatial;
  SpringDescription get _fastEffects;
  SpringDescription get _defaultSpatial;
  SpringDescription get _defaultEffects;
  SpringDescription get _slowSpatial;
  SpringDescription get _slowEffects;

  @override
  SpringDescription get fastSpatial => _overrides.fastSpatial ?? _fastSpatial;

  @override
  SpringDescription get fastEffects => _overrides.fastEffects ?? _fastEffects;

  @override
  SpringDescription get defaultSpatial =>
      _overrides.defaultSpatial ?? _defaultSpatial;

  @override
  SpringDescription get defaultEffects =>
      _overrides.defaultEffects ?? _defaultEffects;

  @override
  SpringDescription get slowSpatial => _overrides.slowSpatial ?? _slowSpatial;

  @override
  SpringDescription get slowEffects => _overrides.slowEffects ?? _slowEffects;

  T _create({SpringThemeDataPartial? overrides});

  @override
  SpringThemeData copyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) => _create(
    overrides: _overrides.copyWith(
      fastSpatial: fastSpatial,
      fastEffects: fastEffects,
      defaultSpatial: defaultSpatial,
      defaultEffects: defaultEffects,
      slowSpatial: slowSpatial,
      slowEffects: slowEffects,
    ),
  );

  @override
  SpringThemeData maybeCopyWith({
    covariant SpringDescription? fastSpatial,
    covariant SpringDescription? fastEffects,
    covariant SpringDescription? defaultSpatial,
    covariant SpringDescription? defaultEffects,
    covariant SpringDescription? slowSpatial,
    covariant SpringDescription? slowEffects,
  }) =>
      fastSpatial != null &&
          fastEffects != null &&
          defaultSpatial != null &&
          defaultEffects != null &&
          slowSpatial != null &&
          slowEffects != null
      ? .from(
          fastSpatial: fastSpatial,
          fastEffects: fastEffects,
          defaultSpatial: defaultSpatial,
          defaultEffects: defaultEffects,
          slowSpatial: slowSpatial,
          slowEffects: slowEffects,
        )
      : fastSpatial != null ||
            fastEffects != null ||
            defaultSpatial != null ||
            defaultEffects != null ||
            slowSpatial != null ||
            slowEffects != null
      ? copyWith(
          fastSpatial: fastSpatial,
          fastEffects: fastEffects,
          defaultSpatial: defaultSpatial,
          defaultEffects: defaultEffects,
          slowSpatial: slowSpatial,
          slowEffects: slowEffects,
        )
      : this;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is T && _overrides == other._overrides;

  @override
  int get hashCode => _overrides.hashCode;
}

final class const _SpringThemeDataStandardDefaults({
  SpringThemeDataPartial? overrides,
}) extends SpringThemeData
    with _SpringThemeDataDefaultsMixin<_SpringThemeDataStandardDefaults> {
  @override
  final SpringThemeDataPartial _overrides = overrides ?? const .from();

  @override
  SpringDescription get _fastSpatial => Springs.standardFastSpatial;

  @override
  SpringDescription get _fastEffects => Springs.standardFastEffects;

  @override
  SpringDescription get _defaultSpatial => Springs.standardDefaultSpatial;

  @override
  SpringDescription get _defaultEffects => Springs.standardDefaultEffects;

  @override
  SpringDescription get _slowSpatial => Springs.standardSlowSpatial;

  @override
  SpringDescription get _slowEffects => Springs.standardSlowEffects;

  @override
  _SpringThemeDataStandardDefaults _create({
    SpringThemeDataPartial? overrides,
  }) => .new(overrides: overrides);
}

final class const _SpringThemeDataExpressiveDefaults({
  SpringThemeDataPartial? overrides,
}) extends SpringThemeData
    with _SpringThemeDataDefaultsMixin<_SpringThemeDataExpressiveDefaults> {
  @override
  final SpringThemeDataPartial _overrides = overrides ?? const .from();

  @override
  SpringDescription get _fastSpatial => Springs.expressiveFastSpatial;

  @override
  SpringDescription get _fastEffects => Springs.expressiveFastEffects;

  @override
  SpringDescription get _defaultSpatial => Springs.expressiveDefaultSpatial;

  @override
  SpringDescription get _defaultEffects => Springs.expressiveDefaultEffects;

  @override
  SpringDescription get _slowSpatial => Springs.expressiveSlowSpatial;

  @override
  SpringDescription get _slowEffects => Springs.expressiveSlowEffects;

  @override
  _SpringThemeDataExpressiveDefaults _create({
    SpringThemeDataPartial? overrides,
  }) => .new(overrides: overrides);
}

abstract class const SpringTheme._({super.key, super.child})
    extends SingleChildStatelessWidget {
  const factory mergeWithResolver({
    Key? key,
    required ThemeResolver<SpringThemeDataPartial> resolver,
    Widget? child,
  }) = _SpringThemeWithResolver<SpringThemeDataPartial>;

  const factory mergeWithCallback({
    Key? key,
    required ThemeResolverCallback<SpringThemeDataPartial> callback,
    Widget? child,
  }) = _SpringThemeWithCallback<SpringThemeDataPartial>;

  const factory mergeWithData({
    Key? key,
    required SpringThemeDataPartial data,
    Widget? child,
  }) = _SpringThemeWithData<SpringThemeDataPartial>;

  const factory replaceWithResolver({
    Key? key,
    required ThemeResolver<SpringThemeData> resolver,
    Widget? child,
  }) = _SpringThemeWithResolver<SpringThemeData>;

  const factory replaceWithCallback({
    Key? key,
    required ThemeResolverCallback<SpringThemeData> callback,
    Widget? child,
  }) = _SpringThemeWithCallback<SpringThemeData>;

  const factory replaceWithData({
    Key? key,
    required SpringThemeData data,
    Widget? child,
  }) = _SpringThemeWithData<SpringThemeData>;

  ThemeResolver<SpringThemeDataPartial> get resolver;

  @override
  Widget buildWithChild(BuildContext context, Widget? child) => child != null
      ? _SpringTheme(resolver: resolver, child: child)
      : const SizedBox.shrink();

  static SpringThemeData? maybeOf(BuildContext context) {
    final overrides = _SpringTheme.maybeOverridesOf(context);
    if (overrides == null) return null;
    return .defaultsStandard(overrides: overrides);
  }

  static SpringThemeData of(BuildContext context) =>
      .defaultsStandard(overrides: _SpringTheme.maybeOverridesOf(context));
}

class const _SpringThemeWithResolver<T extends SpringThemeDataPartial>({
  super.key,
  @override required final ThemeResolver<T> resolver,
  super.child,
}) extends SpringTheme {
  this : super._();

  @override
  SingleChildWidget wrap(BuildContext context, Widget? child) =>
      _SpringThemeWithResolver(key: key, resolver: resolver, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<ThemeResolver<T>>("resolver", resolver));
  }
}

class const _SpringThemeWithCallback<T extends SpringThemeDataPartial>({
  super.key,
  required final ThemeResolverCallback<T> callback,
  super.child,
}) extends SpringTheme {
  this : super._();

  @override
  ThemeResolver<T> get resolver => .callback(callback);

  @override
  SingleChildWidget wrap(BuildContext context, Widget? child) =>
      _SpringThemeWithCallback(key: key, callback: callback, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<ThemeResolverCallback<T>>("callback", callback),
    );
  }
}

class const _SpringThemeWithData<T extends SpringThemeDataPartial>({
  super.key,
  required final T data,
  super.child,
}) extends SpringTheme {
  this : super._();

  @override
  ThemeResolver<T> get resolver => .value(data);

  @override
  SingleChildWidget wrap(BuildContext context, Widget? child) =>
      _SpringThemeWithData(key: key, data: data, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<T>("data", data));
  }
}

final class const _SpringTheme({
  super.key,
  required super.resolver,
  required super.child,
}) extends
        InheritedThemeResolverWidget<
          SpringThemeDataPartial,
          _SpringTheme,
          _SpringThemeElement
        >
    implements InheritedTheme {
  @override
  SpringThemeDataPartial merge(
    SpringThemeDataPartial fallback,
    SpringThemeDataPartial? overrides,
  ) => fallback.maybeMerge(overrides);

  @override
  bool isConcrete(SpringThemeDataPartial data) => data.isConcrete;

  @override
  _SpringThemeElement createElement() => _SpringThemeElement(this);

  @override
  Widget wrap(BuildContext context, Widget child) =>
      _SpringTheme(resolver: resolver, child: child);

  static ThemeResolver<SpringThemeDataPartial>? maybeResolverOf(
    BuildContext context,
  ) =>
      InheritedThemeResolverWidget.maybeResolverOf<
        SpringThemeDataPartial,
        _SpringTheme,
        _SpringThemeElement
      >(context);

  static SpringThemeDataPartial? maybeOverridesOf(BuildContext context) =>
      InheritedThemeResolverWidget.maybeOverridesOf<
        SpringThemeDataPartial,
        _SpringTheme,
        _SpringThemeElement
      >(context);
}

final class _SpringThemeElement(super.widget)
    extends
        InheritedThemeResolverElement<
          SpringThemeDataPartial,
          _SpringTheme,
          _SpringThemeElement
        >;
