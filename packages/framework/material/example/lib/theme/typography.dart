// Open fonts (bundled as assets or available as system fonts)
import 'package:material_example/flutter.dart';

const _googleSans = "Google Sans";
const _googleSansFlex = "Google Sans Flex";
const _roboto = "Roboto";
const _robotoFlex = "Roboto Flex";

abstract class const TypographyThemeDataPartial() with Diagnosticable {
  const factory from({
    TypefaceThemeDataPartial? typeface,
    TypescaleThemeDataPartial? typescale,
  }) = _TypographyThemeDataPartial;

  TypefaceThemeDataPartial? get typeface;

  TypescaleThemeDataPartial? get typescale;

  TypographyThemeDataPartial copyWith({
    covariant TypefaceThemeDataPartial? typeface,
    covariant TypescaleThemeDataPartial? typescale,
  }) => typeface != null || typescale != null
      ? .from(
          typeface: typeface ?? this.typeface,
          typescale: typescale ?? this.typescale,
        )
      : this;

  TypographyThemeDataPartial mergeWith({
    TypefaceThemeDataPartial? typeface,
    TypescaleThemeDataPartial? typescale,
  }) => typeface != null || typescale != null
      ? .from(
          typeface: this.typeface?.maybeMerge(typeface) ?? typeface,
          typescale: this.typescale?.maybeMerge(typescale) ?? typescale,
        )
      : this;

  TypographyThemeDataPartial merge(TypographyThemeDataPartial? other) =>
      other != null
      ? mergeWith(typeface: other.typeface, typescale: other.typescale)
      : this;

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(
        DiagnosticsProperty<TypefaceThemeDataPartial>(
          "typeface",
          typeface,
          defaultValue: null,
        ),
      )
      ..add(
        DiagnosticsProperty<TypescaleThemeDataPartial>(
          "typescale",
          typescale,
          defaultValue: null,
        ),
      );
  }

  /// A Material 3 Expressive type scale which uses Roboto Flex.
  static const expressive2025 = TypographyThemeDataPartial.from(
    typeface: .from(
      // Material 3 Expressive introduced variable font support
      brand: [_robotoFlex, _roboto],
      plain: [_robotoFlex, _roboto],
    ),
  );

  /// A Material 3 Expressive type scale which uses Google Sans Flex,
  /// a previously restricted but freshly opened Google brand font.
  ///
  /// It falls back to using Roboto Flex, then Roboto.
  static const expressive2026 = TypographyThemeDataPartial.from(
    typeface: .from(
      // The ROND axis is currently only available for Google Sans Flex,
      // making it a no-op for most of the other possibly installed fonts.
      // This particular information was ripped from a file
      // located at the path "/product/etc/fonts_customization.xml"
      // on a Google Pixel with Android 16 QPR1 (Material 3 Expressive).
      brand: [_googleSansFlex, _googleSans, _robotoFlex, _roboto],
      plain: [_googleSansFlex, _googleSans, _robotoFlex, _roboto],
    ),
    typescale: .from(
      displayLarge: .from(rond: 0.0),
      displayMedium: .from(rond: 0.0),
      displaySmall: .from(rond: 0.0),
      headlineLarge: .from(rond: 0.0),
      headlineMedium: .from(rond: 0.0),
      headlineSmall: .from(rond: 0.0),
      titleLarge: .from(rond: 0.0),
      titleMedium: .from(rond: 0.0),
      titleSmall: .from(rond: 0.0),
      bodyLarge: .from(rond: 0.0),
      bodyMedium: .from(rond: 0.0),
      bodySmall: .from(rond: 0.0),
      labelLarge: .from(rond: 0.0),
      labelMedium: .from(rond: 0.0),
      labelSmall: .from(rond: 0.0),
      displayLargeEmphasized: .from(rond: 100.0),
      displayMediumEmphasized: .from(rond: 100.0),
      displaySmallEmphasized: .from(rond: 100.0),
      headlineLargeEmphasized: .from(rond: 100.0),
      headlineMediumEmphasized: .from(rond: 100.0),
      headlineSmallEmphasized: .from(rond: 100.0),
      titleLargeEmphasized: .from(rond: 100.0),
      titleMediumEmphasized: .from(rond: 100.0),
      titleSmallEmphasized: .from(rond: 100.0),
      bodyLargeEmphasized: .from(rond: 100.0),
      bodyMediumEmphasized: .from(rond: 100.0),
      bodySmallEmphasized: .from(rond: 100.0),
      labelLargeEmphasized: .from(rond: 100.0),
      labelMediumEmphasized: .from(rond: 100.0),
      labelSmallEmphasized: .from(rond: 100.0),
    ),
  );
}

final class const _TypographyThemeDataPartial({
  @override final TypefaceThemeDataPartial? typeface,
  @override final TypescaleThemeDataPartial? typescale,
}) extends TypographyThemeDataPartial {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TypographyThemeDataPartial &&
          typeface == other.typeface &&
          typescale == other.typescale;

  @override
  int get hashCode => Object.hash(typeface, typescale);
}

abstract class const TypographyThemeData() extends TypographyThemeDataPartial {
  const factory from({
    required TypefaceThemeData typeface,
    required TypescaleThemeData typescale,
  }) = _TypographyThemeData;

  @override
  TypefaceThemeData get typeface;

  @override
  TypescaleThemeData get typescale;

  @override
  TypographyThemeData copyWith({
    covariant TypefaceThemeData? typeface,
    covariant TypescaleThemeData? typescale,
  }) => typeface != null || typescale != null
      ? .from(
          typeface: typeface ?? this.typeface,
          typescale: typescale ?? this.typescale,
        )
      : this;

  @override
  TypographyThemeData mergeWith({
    TypefaceThemeDataPartial? typeface,
    TypescaleThemeDataPartial? typescale,
  }) => typeface != null || typescale != null
      ? .from(
          typeface: this.typeface.maybeMerge(typeface),
          typescale: this.typescale.maybeMerge(typescale),
        )
      : this;

  @override
  TypographyThemeData merge(TypographyThemeDataPartial? other) => other != null
      ? mergeWith(typeface: other.typeface, typescale: other.typescale)
      : this;

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty<TypefaceThemeData>("typeface", typeface))
      ..add(DiagnosticsProperty<TypescaleThemeData>("typescale", typescale));
  }
}

final class const _TypographyThemeData({
  @override required final TypefaceThemeData typeface,
  @override required final TypescaleThemeData typescale,
}) extends TypographyThemeData {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TypographyThemeData &&
          typeface == other.typeface &&
          typescale == other.typescale;

  @override
  int get hashCode => Object.hash(typeface, typescale);
}

class const TypographyTheme({
  super.key,
  required final TypographyThemeData data,
  @override required final Widget child,
}) extends StatelessWidget implements ProxyWidget {
  @override
  Widget build(BuildContext context) => TypefaceTheme.mergeWithData(
    data: data.typeface,
    child: TypescaleTheme.replaceWithData(data: data.typescale, child: child),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<TypographyThemeData>("data", data));
  }

  static Widget merge({
    Key? key,
    required TypographyThemeDataPartial data,
    required Widget child,
  }) => Builder(
    builder: (context) =>
        TypographyTheme(key: key, data: of(context).merge(data), child: child),
  );

  // static TypographyThemeData? maybeOf(BuildContext context) {
  //   final typefaceTheme = TypefaceTheme.maybeOf(context);
  //   final typescaleTheme = TypescaleTheme.maybeOf(context);
  //   return typefaceTheme != null && typescaleTheme != null
  //       ? .from(typeface: typefaceTheme, typescale: typescaleTheme)
  //       : null;
  // }

  static TypographyThemeData of(BuildContext context) => .from(
    typeface: TypefaceTheme.of(context),
    typescale: TypescaleTheme.of(context),
  );
}

class const TypographyDefaults.from({
  final TypefaceThemeDataPartial typeface = const .from(),
  final TypescaleThemeDataPartial typescale = const .from(),
}) with Diagnosticable {
  // TODO: implement TypographyDefaults.fromPlatform
  factory fromPlatform(TargetPlatform platform) => switch (platform) {
    _ => const .from(),
  };

  TypographyDefaults copyWith({
    covariant TypefaceThemeDataPartial? typeface,
    covariant TypescaleThemeDataPartial? typescale,
  }) => typeface != null || typescale != null
      ? .from(
          typeface: typeface ?? this.typeface,
          typescale: typescale ?? this.typescale,
        )
      : this;

  TypographyDefaults mergeWith({
    TypefaceThemeDataPartial? typeface,
    TypescaleThemeDataPartial? typescale,
  }) => typeface != null || typescale != null
      ? .from(
          typeface: this.typeface.maybeMerge(typeface),
          typescale: this.typescale.maybeMerge(typescale),
        )
      : this;

  TypographyDefaults merge(TypographyDefaults? other) => other != null
      ? mergeWith(typeface: other.typeface, typescale: other.typescale)
      : this;

  @override
  // ignore: must_call_super
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(
        DiagnosticsProperty<TypefaceThemeDataPartial>(
          "typeface",
          typeface,
          defaultValue: const TypefaceThemeDataPartial.from(),
        ),
      )
      ..add(
        DiagnosticsProperty<TypescaleThemeDataPartial>(
          "typescale",
          typescale,
          defaultValue: const TypescaleThemeDataPartial.from(),
        ),
      );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is TypographyDefaults &&
          typeface == other.typeface &&
          typescale == other.typescale;

  @override
  int get hashCode => Object.hash(typeface, typescale);

  /// A Material 3 Expressive type scale which uses Roboto Flex.
  static const expressive2025 = TypographyDefaults.from(
    typeface: .from(
      // Material 3 Expressive introduced variable font support
      brand: [_robotoFlex, _roboto],
      plain: [_robotoFlex, _roboto],
    ),
  );

  /// A Material 3 Expressive type scale which uses Google Sans Flex,
  /// a previously restricted but freshly opened Google brand font.
  ///
  /// It falls back to using Roboto Flex, then Roboto.
  static const expressive2026 = TypographyDefaults.from(
    typeface: .from(
      // The ROND axis is currently only available for Google Sans Flex,
      // making it a no-op for most of the other possibly installed fonts.
      // This particular information was ripped from a file
      // located at the path "/product/etc/fonts_customization.xml"
      // on a Google Pixel with Android 16 QPR1 (Material 3 Expressive).
      brand: [_googleSansFlex, _googleSans, _robotoFlex, _roboto],
      plain: [_googleSansFlex, _googleSans, _robotoFlex, _roboto],
    ),
    typescale: .from(
      displayLarge: .from(rond: 0.0),
      displayMedium: .from(rond: 0.0),
      displaySmall: .from(rond: 0.0),
      headlineLarge: .from(rond: 0.0),
      headlineMedium: .from(rond: 0.0),
      headlineSmall: .from(rond: 0.0),
      titleLarge: .from(rond: 0.0),
      titleMedium: .from(rond: 0.0),
      titleSmall: .from(rond: 0.0),
      bodyLarge: .from(rond: 0.0),
      bodyMedium: .from(rond: 0.0),
      bodySmall: .from(rond: 0.0),
      labelLarge: .from(rond: 0.0),
      labelMedium: .from(rond: 0.0),
      labelSmall: .from(rond: 0.0),
      displayLargeEmphasized: .from(rond: 100.0),
      displayMediumEmphasized: .from(rond: 100.0),
      displaySmallEmphasized: .from(rond: 100.0),
      headlineLargeEmphasized: .from(rond: 100.0),
      headlineMediumEmphasized: .from(rond: 100.0),
      headlineSmallEmphasized: .from(rond: 100.0),
      titleLargeEmphasized: .from(rond: 100.0),
      titleMediumEmphasized: .from(rond: 100.0),
      titleSmallEmphasized: .from(rond: 100.0),
      bodyLargeEmphasized: .from(rond: 100.0),
      bodyMediumEmphasized: .from(rond: 100.0),
      bodySmallEmphasized: .from(rond: 100.0),
      labelLargeEmphasized: .from(rond: 100.0),
      labelMediumEmphasized: .from(rond: 100.0),
      labelSmallEmphasized: .from(rond: 100.0),
    ),
  );
}
