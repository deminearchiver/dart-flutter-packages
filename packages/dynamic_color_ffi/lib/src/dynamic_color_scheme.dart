import 'package:flutter/foundation.dart';
import 'package:libmonet/libmonet.dart';
import 'package:material_ui/material_ui.dart';

@immutable
abstract class const DynamicColorScheme._() with Diagnosticable {
  const factory({
    required Brightness brightness,
    Color? primaryPaletteKeyColor,
    Color? secondaryPaletteKeyColor,
    Color? tertiaryPaletteKeyColor,
    Color? neutralPaletteKeyColor,
    Color? neutralVariantPaletteKeyColor,
    Color? errorPaletteKeyColor,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? surfaceDim,
    Color? surfaceBright,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? onSurface,
    Color? surfaceVariant,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? inverseSurface,
    Color? inverseOnSurface,
    Color? shadow,
    Color? scrim,
    Color? surfaceTint,
    Color? primary,
    Color? primaryDim,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? primaryFixed,
    Color? primaryFixedDim,
    Color? onPrimaryFixed,
    Color? onPrimaryFixedVariant,
    Color? inversePrimary,
    Color? secondary,
    Color? secondaryDim,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? secondaryFixed,
    Color? secondaryFixedDim,
    Color? onSecondaryFixed,
    Color? onSecondaryFixedVariant,
    Color? tertiary,
    Color? tertiaryDim,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? tertiaryFixed,
    Color? tertiaryFixedDim,
    Color? onTertiaryFixed,
    Color? onTertiaryFixedVariant,
    Color? error,
    Color? errorDim,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? controlActivated,
    Color? controlNormal,
    Color? controlHighlight,
    Color? textPrimaryInverse,
    Color? textSecondaryAndTertiaryInverse,
    Color? textPrimaryInverseDisableOnly,
    Color? textSecondaryAndTertiaryInverseDisabled,
    Color? textHintInverse,
  }) = _DynamicColorScheme;

  Brightness get brightness;
  Color? get primaryPaletteKeyColor;
  Color? get secondaryPaletteKeyColor;
  Color? get tertiaryPaletteKeyColor;
  Color? get neutralPaletteKeyColor;
  Color? get neutralVariantPaletteKeyColor;
  Color? get errorPaletteKeyColor;
  Color? get background;
  Color? get onBackground;
  Color? get surface;
  Color? get surfaceDim;
  Color? get surfaceBright;
  Color? get surfaceContainerLowest;
  Color? get surfaceContainerLow;
  Color? get surfaceContainer;
  Color? get surfaceContainerHigh;
  Color? get surfaceContainerHighest;
  Color? get onSurface;
  Color? get surfaceVariant;
  Color? get onSurfaceVariant;
  Color? get outline;
  Color? get outlineVariant;
  Color? get inverseSurface;
  Color? get inverseOnSurface;
  Color? get shadow;
  Color? get scrim;
  Color? get surfaceTint;
  Color? get primary;
  Color? get primaryDim;
  Color? get onPrimary;
  Color? get primaryContainer;
  Color? get onPrimaryContainer;
  Color? get primaryFixed;
  Color? get primaryFixedDim;
  Color? get onPrimaryFixed;
  Color? get onPrimaryFixedVariant;
  Color? get inversePrimary;
  Color? get secondary;
  Color? get secondaryDim;
  Color? get onSecondary;
  Color? get secondaryContainer;
  Color? get onSecondaryContainer;
  Color? get secondaryFixed;
  Color? get secondaryFixedDim;
  Color? get onSecondaryFixed;
  Color? get onSecondaryFixedVariant;
  Color? get tertiary;
  Color? get tertiaryDim;
  Color? get onTertiary;
  Color? get tertiaryContainer;
  Color? get onTertiaryContainer;
  Color? get tertiaryFixed;
  Color? get tertiaryFixedDim;
  Color? get onTertiaryFixed;
  Color? get onTertiaryFixedVariant;
  Color? get error;
  Color? get errorDim;
  Color? get onError;
  Color? get errorContainer;
  Color? get onErrorContainer;
  Color? get controlActivated;
  Color? get controlNormal;
  Color? get controlHighlight;
  Color? get textPrimaryInverse;
  Color? get textSecondaryAndTertiaryInverse;
  Color? get textPrimaryInverseDisableOnly;
  Color? get textSecondaryAndTertiaryInverseDisabled;
  Color? get textHintInverse;

  ResolvedDynamicColorScheme resolve(DynamicScheme fallbackScheme) =>
      _ResolvedDynamicColorSchemeWithFallback(this, fallbackScheme);
}

final class const _DynamicColorScheme({
  @override required final Brightness brightness,
  @override final Color? primaryPaletteKeyColor,
  @override final Color? secondaryPaletteKeyColor,
  @override final Color? tertiaryPaletteKeyColor,
  @override final Color? neutralPaletteKeyColor,
  @override final Color? neutralVariantPaletteKeyColor,
  @override final Color? errorPaletteKeyColor,
  @override final Color? background,
  @override final Color? onBackground,
  @override final Color? surface,
  @override final Color? surfaceDim,
  @override final Color? surfaceBright,
  @override final Color? surfaceContainerLowest,
  @override final Color? surfaceContainerLow,
  @override final Color? surfaceContainer,
  @override final Color? surfaceContainerHigh,
  @override final Color? surfaceContainerHighest,
  @override final Color? onSurface,
  @override final Color? surfaceVariant,
  @override final Color? onSurfaceVariant,
  @override final Color? outline,
  @override final Color? outlineVariant,
  @override final Color? inverseSurface,
  @override final Color? inverseOnSurface,
  @override final Color? shadow,
  @override final Color? scrim,
  @override final Color? surfaceTint,
  @override final Color? primary,
  @override final Color? primaryDim,
  @override final Color? onPrimary,
  @override final Color? primaryContainer,
  @override final Color? onPrimaryContainer,
  @override final Color? primaryFixed,
  @override final Color? primaryFixedDim,
  @override final Color? onPrimaryFixed,
  @override final Color? onPrimaryFixedVariant,
  @override final Color? inversePrimary,
  @override final Color? secondary,
  @override final Color? secondaryDim,
  @override final Color? onSecondary,
  @override final Color? secondaryContainer,
  @override final Color? onSecondaryContainer,
  @override final Color? secondaryFixed,
  @override final Color? secondaryFixedDim,
  @override final Color? onSecondaryFixed,
  @override final Color? onSecondaryFixedVariant,
  @override final Color? tertiary,
  @override final Color? tertiaryDim,
  @override final Color? onTertiary,
  @override final Color? tertiaryContainer,
  @override final Color? onTertiaryContainer,
  @override final Color? tertiaryFixed,
  @override final Color? tertiaryFixedDim,
  @override final Color? onTertiaryFixed,
  @override final Color? onTertiaryFixedVariant,
  @override final Color? error,
  @override final Color? errorDim,
  @override final Color? onError,
  @override final Color? errorContainer,
  @override final Color? onErrorContainer,
  @override final Color? controlActivated,
  @override final Color? controlNormal,
  @override final Color? controlHighlight,
  @override final Color? textPrimaryInverse,
  @override final Color? textSecondaryAndTertiaryInverse,
  @override final Color? textPrimaryInverseDisableOnly,
  @override final Color? textSecondaryAndTertiaryInverseDisabled,
  @override final Color? textHintInverse,
}) extends DynamicColorScheme {
  this : super._();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DynamicColorScheme &&
          brightness == other.brightness &&
          primaryPaletteKeyColor == other.primaryPaletteKeyColor &&
          secondaryPaletteKeyColor == other.secondaryPaletteKeyColor &&
          tertiaryPaletteKeyColor == other.tertiaryPaletteKeyColor &&
          neutralPaletteKeyColor == other.neutralPaletteKeyColor &&
          neutralVariantPaletteKeyColor ==
              other.neutralVariantPaletteKeyColor &&
          errorPaletteKeyColor == other.errorPaletteKeyColor &&
          background == other.background &&
          onBackground == other.onBackground &&
          surface == other.surface &&
          surfaceDim == other.surfaceDim &&
          surfaceBright == other.surfaceBright &&
          surfaceContainerLowest == other.surfaceContainerLowest &&
          surfaceContainerLow == other.surfaceContainerLow &&
          surfaceContainer == other.surfaceContainer &&
          surfaceContainerHigh == other.surfaceContainerHigh &&
          surfaceContainerHighest == other.surfaceContainerHighest &&
          onSurface == other.onSurface &&
          surfaceVariant == other.surfaceVariant &&
          onSurfaceVariant == other.onSurfaceVariant &&
          outline == other.outline &&
          outlineVariant == other.outlineVariant &&
          inverseSurface == other.inverseSurface &&
          inverseOnSurface == other.inverseOnSurface &&
          shadow == other.shadow &&
          scrim == other.scrim &&
          surfaceTint == other.surfaceTint &&
          primary == other.primary &&
          primaryDim == other.primaryDim &&
          onPrimary == other.onPrimary &&
          primaryContainer == other.primaryContainer &&
          onPrimaryContainer == other.onPrimaryContainer &&
          primaryFixed == other.primaryFixed &&
          primaryFixedDim == other.primaryFixedDim &&
          onPrimaryFixed == other.onPrimaryFixed &&
          onPrimaryFixedVariant == other.onPrimaryFixedVariant &&
          inversePrimary == other.inversePrimary &&
          secondary == other.secondary &&
          secondaryDim == other.secondaryDim &&
          onSecondary == other.onSecondary &&
          secondaryContainer == other.secondaryContainer &&
          onSecondaryContainer == other.onSecondaryContainer &&
          secondaryFixed == other.secondaryFixed &&
          secondaryFixedDim == other.secondaryFixedDim &&
          onSecondaryFixed == other.onSecondaryFixed &&
          onSecondaryFixedVariant == other.onSecondaryFixedVariant &&
          tertiary == other.tertiary &&
          tertiaryDim == other.tertiaryDim &&
          onTertiary == other.onTertiary &&
          tertiaryContainer == other.tertiaryContainer &&
          onTertiaryContainer == other.onTertiaryContainer &&
          tertiaryFixed == other.tertiaryFixed &&
          tertiaryFixedDim == other.tertiaryFixedDim &&
          onTertiaryFixed == other.onTertiaryFixed &&
          onTertiaryFixedVariant == other.onTertiaryFixedVariant &&
          error == other.error &&
          errorDim == other.errorDim &&
          onError == other.onError &&
          errorContainer == other.errorContainer &&
          onErrorContainer == other.onErrorContainer &&
          controlActivated == other.controlActivated &&
          controlNormal == other.controlNormal &&
          controlHighlight == other.controlHighlight &&
          textPrimaryInverse == other.textPrimaryInverse &&
          textSecondaryAndTertiaryInverse ==
              other.textSecondaryAndTertiaryInverse &&
          textPrimaryInverseDisableOnly ==
              other.textPrimaryInverseDisableOnly &&
          textSecondaryAndTertiaryInverseDisabled ==
              other.textSecondaryAndTertiaryInverseDisabled &&
          textHintInverse == other.textHintInverse;

  @override
  int get hashCode => Object.hash(
    Object.hash(
      Object.hash(
        Object.hash(
          brightness,
          primaryPaletteKeyColor,
          secondaryPaletteKeyColor,
          tertiaryPaletteKeyColor,
          neutralPaletteKeyColor,
          neutralVariantPaletteKeyColor,
          errorPaletteKeyColor,
          background,
          onBackground,
          surface,
          surfaceDim,
          surfaceBright,
          surfaceContainerLowest,
          surfaceContainerLow,
          surfaceContainer,
          surfaceContainerHigh,
          surfaceContainerHighest,
          onSurface,
          surfaceVariant,
          onSurfaceVariant,
        ),
        outline,
        outlineVariant,
        inverseSurface,
        inverseOnSurface,
        shadow,
        scrim,
        surfaceTint,
        primary,
        primaryDim,
        onPrimary,
        primaryContainer,
        onPrimaryContainer,
        primaryFixed,
        primaryFixedDim,
        onPrimaryFixed,
        onPrimaryFixedVariant,
        inversePrimary,
        secondary,
        secondaryDim,
      ),
      onSecondary,
      secondaryContainer,
      onSecondaryContainer,
      secondaryFixed,
      secondaryFixedDim,
      onSecondaryFixed,
      onSecondaryFixedVariant,
      tertiary,
      tertiaryDim,
      onTertiary,
      tertiaryContainer,
      onTertiaryContainer,
      tertiaryFixed,
      tertiaryFixedDim,
      onTertiaryFixed,
      onTertiaryFixedVariant,
      error,
      errorDim,
      onError,
    ),
    errorContainer,
    onErrorContainer,
    controlActivated,
    controlNormal,
    controlHighlight,
    textPrimaryInverse,
    textSecondaryAndTertiaryInverse,
    textPrimaryInverseDisableOnly,
    textSecondaryAndTertiaryInverseDisabled,
    textHintInverse,
  );
}

@immutable
abstract class const ResolvedDynamicColorScheme._() with Diagnosticable {
  const factory({
    required Brightness brightness,
    required Color primaryPaletteKeyColor,
    required Color secondaryPaletteKeyColor,
    required Color tertiaryPaletteKeyColor,
    required Color neutralPaletteKeyColor,
    required Color neutralVariantPaletteKeyColor,
    required Color errorPaletteKeyColor,
    required Color background,
    required Color onBackground,
    required Color surface,
    required Color surfaceDim,
    required Color surfaceBright,
    required Color surfaceContainerLowest,
    required Color surfaceContainerLow,
    required Color surfaceContainer,
    required Color surfaceContainerHigh,
    required Color surfaceContainerHighest,
    required Color onSurface,
    required Color surfaceVariant,
    required Color onSurfaceVariant,
    required Color outline,
    required Color outlineVariant,
    required Color inverseSurface,
    required Color inverseOnSurface,
    required Color shadow,
    required Color scrim,
    required Color surfaceTint,
    required Color primary,
    required Color primaryDim,
    required Color onPrimary,
    required Color primaryContainer,
    required Color onPrimaryContainer,
    required Color primaryFixed,
    required Color primaryFixedDim,
    required Color onPrimaryFixed,
    required Color onPrimaryFixedVariant,
    required Color inversePrimary,
    required Color secondary,
    required Color secondaryDim,
    required Color onSecondary,
    required Color secondaryContainer,
    required Color onSecondaryContainer,
    required Color secondaryFixed,
    required Color secondaryFixedDim,
    required Color onSecondaryFixed,
    required Color onSecondaryFixedVariant,
    required Color tertiary,
    required Color tertiaryDim,
    required Color onTertiary,
    required Color tertiaryContainer,
    required Color onTertiaryContainer,
    required Color tertiaryFixed,
    required Color tertiaryFixedDim,
    required Color onTertiaryFixed,
    required Color onTertiaryFixedVariant,
    required Color error,
    required Color errorDim,
    required Color onError,
    required Color errorContainer,
    required Color onErrorContainer,
  }) = _ResolvedDynamicColorScheme;

  Brightness get brightness;
  Color get primaryPaletteKeyColor;
  Color get secondaryPaletteKeyColor;
  Color get tertiaryPaletteKeyColor;
  Color get neutralPaletteKeyColor;
  Color get neutralVariantPaletteKeyColor;
  Color get errorPaletteKeyColor;
  Color get background;
  Color get onBackground;
  Color get surface;
  Color get surfaceDim;
  Color get surfaceBright;
  Color get surfaceContainerLowest;
  Color get surfaceContainerLow;
  Color get surfaceContainer;
  Color get surfaceContainerHigh;
  Color get surfaceContainerHighest;
  Color get onSurface;
  Color get surfaceVariant;
  Color get onSurfaceVariant;
  Color get outline;
  Color get outlineVariant;
  Color get inverseSurface;
  Color get inverseOnSurface;
  Color get shadow;
  Color get scrim;
  Color get surfaceTint;
  Color get primary;
  Color get primaryDim;
  Color get onPrimary;
  Color get primaryContainer;
  Color get onPrimaryContainer;
  Color get primaryFixed;
  Color get primaryFixedDim;
  Color get onPrimaryFixed;
  Color get onPrimaryFixedVariant;
  Color get inversePrimary;
  Color get secondary;
  Color get secondaryDim;
  Color get onSecondary;
  Color get secondaryContainer;
  Color get onSecondaryContainer;
  Color get secondaryFixed;
  Color get secondaryFixedDim;
  Color get onSecondaryFixed;
  Color get onSecondaryFixedVariant;
  Color get tertiary;
  Color get tertiaryDim;
  Color get onTertiary;
  Color get tertiaryContainer;
  Color get onTertiaryContainer;
  Color get tertiaryFixed;
  Color get tertiaryFixedDim;
  Color get onTertiaryFixed;
  Color get onTertiaryFixedVariant;
  Color get error;
  Color get errorDim;
  Color get onError;
  Color get errorContainer;
  Color get onErrorContainer;
}

final class const _ResolvedDynamicColorScheme({
  @override required final Brightness brightness,
  @override required final Color primaryPaletteKeyColor,
  @override required final Color secondaryPaletteKeyColor,
  @override required final Color tertiaryPaletteKeyColor,
  @override required final Color neutralPaletteKeyColor,
  @override required final Color neutralVariantPaletteKeyColor,
  @override required final Color errorPaletteKeyColor,
  @override required final Color background,
  @override required final Color onBackground,
  @override required final Color surface,
  @override required final Color surfaceDim,
  @override required final Color surfaceBright,
  @override required final Color surfaceContainerLowest,
  @override required final Color surfaceContainerLow,
  @override required final Color surfaceContainer,
  @override required final Color surfaceContainerHigh,
  @override required final Color surfaceContainerHighest,
  @override required final Color onSurface,
  @override required final Color surfaceVariant,
  @override required final Color onSurfaceVariant,
  @override required final Color outline,
  @override required final Color outlineVariant,
  @override required final Color inverseSurface,
  @override required final Color inverseOnSurface,
  @override required final Color shadow,
  @override required final Color scrim,
  @override required final Color surfaceTint,
  @override required final Color primary,
  @override required final Color primaryDim,
  @override required final Color onPrimary,
  @override required final Color primaryContainer,
  @override required final Color onPrimaryContainer,
  @override required final Color primaryFixed,
  @override required final Color primaryFixedDim,
  @override required final Color onPrimaryFixed,
  @override required final Color onPrimaryFixedVariant,
  @override required final Color inversePrimary,
  @override required final Color secondary,
  @override required final Color secondaryDim,
  @override required final Color onSecondary,
  @override required final Color secondaryContainer,
  @override required final Color onSecondaryContainer,
  @override required final Color secondaryFixed,
  @override required final Color secondaryFixedDim,
  @override required final Color onSecondaryFixed,
  @override required final Color onSecondaryFixedVariant,
  @override required final Color tertiary,
  @override required final Color tertiaryDim,
  @override required final Color onTertiary,
  @override required final Color tertiaryContainer,
  @override required final Color onTertiaryContainer,
  @override required final Color tertiaryFixed,
  @override required final Color tertiaryFixedDim,
  @override required final Color onTertiaryFixed,
  @override required final Color onTertiaryFixedVariant,
  @override required final Color error,
  @override required final Color errorDim,
  @override required final Color onError,
  @override required final Color errorContainer,
  @override required final Color onErrorContainer,
}) extends ResolvedDynamicColorScheme {
  this : super._();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ResolvedDynamicColorScheme &&
          brightness == other.brightness &&
          primaryPaletteKeyColor == other.primaryPaletteKeyColor &&
          secondaryPaletteKeyColor == other.secondaryPaletteKeyColor &&
          tertiaryPaletteKeyColor == other.tertiaryPaletteKeyColor &&
          neutralPaletteKeyColor == other.neutralPaletteKeyColor &&
          neutralVariantPaletteKeyColor ==
              other.neutralVariantPaletteKeyColor &&
          errorPaletteKeyColor == other.errorPaletteKeyColor &&
          background == other.background &&
          onBackground == other.onBackground &&
          surface == other.surface &&
          surfaceDim == other.surfaceDim &&
          surfaceBright == other.surfaceBright &&
          surfaceContainerLowest == other.surfaceContainerLowest &&
          surfaceContainerLow == other.surfaceContainerLow &&
          surfaceContainer == other.surfaceContainer &&
          surfaceContainerHigh == other.surfaceContainerHigh &&
          surfaceContainerHighest == other.surfaceContainerHighest &&
          onSurface == other.onSurface &&
          surfaceVariant == other.surfaceVariant &&
          onSurfaceVariant == other.onSurfaceVariant &&
          outline == other.outline &&
          outlineVariant == other.outlineVariant &&
          inverseSurface == other.inverseSurface &&
          inverseOnSurface == other.inverseOnSurface &&
          shadow == other.shadow &&
          scrim == other.scrim &&
          surfaceTint == other.surfaceTint &&
          primary == other.primary &&
          primaryDim == other.primaryDim &&
          onPrimary == other.onPrimary &&
          primaryContainer == other.primaryContainer &&
          onPrimaryContainer == other.onPrimaryContainer &&
          primaryFixed == other.primaryFixed &&
          primaryFixedDim == other.primaryFixedDim &&
          onPrimaryFixed == other.onPrimaryFixed &&
          onPrimaryFixedVariant == other.onPrimaryFixedVariant &&
          inversePrimary == other.inversePrimary &&
          secondary == other.secondary &&
          secondaryDim == other.secondaryDim &&
          onSecondary == other.onSecondary &&
          secondaryContainer == other.secondaryContainer &&
          onSecondaryContainer == other.onSecondaryContainer &&
          secondaryFixed == other.secondaryFixed &&
          secondaryFixedDim == other.secondaryFixedDim &&
          onSecondaryFixed == other.onSecondaryFixed &&
          onSecondaryFixedVariant == other.onSecondaryFixedVariant &&
          tertiary == other.tertiary &&
          tertiaryDim == other.tertiaryDim &&
          onTertiary == other.onTertiary &&
          tertiaryContainer == other.tertiaryContainer &&
          onTertiaryContainer == other.onTertiaryContainer &&
          tertiaryFixed == other.tertiaryFixed &&
          tertiaryFixedDim == other.tertiaryFixedDim &&
          onTertiaryFixed == other.onTertiaryFixed &&
          onTertiaryFixedVariant == other.onTertiaryFixedVariant &&
          error == other.error &&
          errorDim == other.errorDim &&
          onError == other.onError &&
          errorContainer == other.errorContainer &&
          onErrorContainer == other.onErrorContainer;

  @override
  int get hashCode => Object.hash(
    Object.hash(
      Object.hash(
        Object.hash(
          brightness,
          primaryPaletteKeyColor,
          secondaryPaletteKeyColor,
          tertiaryPaletteKeyColor,
          neutralPaletteKeyColor,
          neutralVariantPaletteKeyColor,
          errorPaletteKeyColor,
          background,
          onBackground,
          surface,
          surfaceDim,
          surfaceBright,
          surfaceContainerLowest,
          surfaceContainerLow,
          surfaceContainer,
          surfaceContainerHigh,
          surfaceContainerHighest,
          onSurface,
          surfaceVariant,
          onSurfaceVariant,
        ),
        outline,
        outlineVariant,
        inverseSurface,
        inverseOnSurface,
        shadow,
        scrim,
        surfaceTint,
        primary,
        primaryDim,
        onPrimary,
        primaryContainer,
        onPrimaryContainer,
        primaryFixed,
        primaryFixedDim,
        onPrimaryFixed,
        onPrimaryFixedVariant,
        inversePrimary,
        secondary,
        secondaryDim,
      ),
      onSecondary,
      secondaryContainer,
      onSecondaryContainer,
      secondaryFixed,
      secondaryFixedDim,
      onSecondaryFixed,
      onSecondaryFixedVariant,
      tertiary,
      tertiaryDim,
      onTertiary,
      tertiaryContainer,
      onTertiaryContainer,
      tertiaryFixed,
      tertiaryFixedDim,
      onTertiaryFixed,
      onTertiaryFixedVariant,
      error,
      errorDim,
      onError,
    ),
    errorContainer,
    onErrorContainer,
  );
}

final class _DynamicSchemeCache(final DynamicScheme _scheme) {
  late final Color primaryPaletteKeyColor = Color(
    _scheme.primaryPaletteKeyColor,
  );

  late final Color secondaryPaletteKeyColor = Color(
    _scheme.secondaryPaletteKeyColor,
  );

  late final Color tertiaryPaletteKeyColor = Color(
    _scheme.tertiaryPaletteKeyColor,
  );

  late final Color neutralPaletteKeyColor = Color(
    _scheme.neutralPaletteKeyColor,
  );

  late final Color neutralVariantPaletteKeyColor = Color(
    _scheme.neutralVariantPaletteKeyColor,
  );

  late final Color errorPaletteKeyColor = Color(_scheme.errorPaletteKeyColor);

  late final Color background = Color(_scheme.background);

  late final Color onBackground = Color(_scheme.onBackground);

  late final Color surface = Color(_scheme.surface);

  late final Color surfaceDim = Color(_scheme.surfaceDim);

  late final Color surfaceBright = Color(_scheme.surfaceBright);

  late final Color surfaceContainerLowest = Color(
    _scheme.surfaceContainerLowest,
  );

  late final Color surfaceContainerLow = Color(_scheme.surfaceContainerLow);

  late final Color surfaceContainer = Color(_scheme.surfaceContainer);

  late final Color surfaceContainerHigh = Color(_scheme.surfaceContainerHigh);

  late final Color surfaceContainerHighest = Color(
    _scheme.surfaceContainerHighest,
  );

  late final Color onSurface = Color(_scheme.onSurface);

  late final Color surfaceVariant = Color(_scheme.surfaceVariant);

  late final Color onSurfaceVariant = Color(_scheme.onSurfaceVariant);

  late final Color outline = Color(_scheme.outline);

  late final Color outlineVariant = Color(_scheme.outlineVariant);

  late final Color inverseSurface = Color(_scheme.inverseSurface);

  late final Color inverseOnSurface = Color(_scheme.inverseOnSurface);

  late final Color shadow = Color(_scheme.shadow);

  late final Color scrim = Color(_scheme.scrim);

  late final Color surfaceTint = Color(_scheme.surfaceTint);

  late final Color primary = Color(_scheme.primary);

  late final Color primaryDim = Color(_scheme.primaryDim);

  late final Color onPrimary = Color(_scheme.onPrimary);

  late final Color primaryContainer = Color(_scheme.primaryContainer);

  late final Color onPrimaryContainer = Color(_scheme.onPrimaryContainer);

  late final Color primaryFixed = Color(_scheme.primaryFixed);

  late final Color primaryFixedDim = Color(_scheme.primaryFixedDim);

  late final Color onPrimaryFixed = Color(_scheme.onPrimaryFixed);

  late final Color onPrimaryFixedVariant = Color(_scheme.onPrimaryFixedVariant);

  late final Color inversePrimary = Color(_scheme.inversePrimary);

  late final Color secondary = Color(_scheme.secondary);

  late final Color secondaryDim = Color(_scheme.secondaryDim);

  late final Color onSecondary = Color(_scheme.onSecondary);

  late final Color secondaryContainer = Color(_scheme.secondaryContainer);

  late final Color onSecondaryContainer = Color(_scheme.onSecondaryContainer);

  late final Color secondaryFixed = Color(_scheme.secondaryFixed);

  late final Color secondaryFixedDim = Color(_scheme.secondaryFixedDim);

  late final Color onSecondaryFixed = Color(_scheme.onSecondaryFixed);

  late final Color onSecondaryFixedVariant = Color(
    _scheme.onSecondaryFixedVariant,
  );

  late final Color tertiary = Color(_scheme.tertiary);

  late final Color tertiaryDim = Color(_scheme.tertiaryDim);

  late final Color onTertiary = Color(_scheme.onTertiary);

  late final Color tertiaryContainer = Color(_scheme.tertiaryContainer);

  late final Color onTertiaryContainer = Color(_scheme.onTertiaryContainer);

  late final Color tertiaryFixed = Color(_scheme.tertiaryFixed);

  late final Color tertiaryFixedDim = Color(_scheme.tertiaryFixedDim);

  late final Color onTertiaryFixed = Color(_scheme.onTertiaryFixed);

  late final Color onTertiaryFixedVariant = Color(
    _scheme.onTertiaryFixedVariant,
  );

  late final Color error = Color(_scheme.error);

  late final Color errorDim = Color(_scheme.errorDim);

  late final Color onError = Color(_scheme.onError);

  late final Color errorContainer = Color(_scheme.errorContainer);

  late final Color onErrorContainer = Color(_scheme.onErrorContainer);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DynamicSchemeCache && _scheme == other._scheme;

  @override
  int get hashCode => _scheme.hashCode;
}

final class const _ResolvedDynamicColorSchemeWithFallback._({
  required final DynamicColorScheme _scheme,
  required final _DynamicSchemeCache _cache,
  final Brightness? _brightness,
  final Color? _primaryPaletteKeyColor,
  final Color? _secondaryPaletteKeyColor,
  final Color? _tertiaryPaletteKeyColor,
  final Color? _neutralPaletteKeyColor,
  final Color? _neutralVariantPaletteKeyColor,
  final Color? _errorPaletteKeyColor,
  final Color? _background,
  final Color? _onBackground,
  final Color? _surface,
  final Color? _surfaceDim,
  final Color? _surfaceBright,
  final Color? _surfaceContainerLowest,
  final Color? _surfaceContainerLow,
  final Color? _surfaceContainer,
  final Color? _surfaceContainerHigh,
  final Color? _surfaceContainerHighest,
  final Color? _onSurface,
  final Color? _surfaceVariant,
  final Color? _onSurfaceVariant,
  final Color? _outline,
  final Color? _outlineVariant,
  final Color? _inverseSurface,
  final Color? _inverseOnSurface,
  final Color? _shadow,
  final Color? _scrim,
  final Color? _surfaceTint,
  final Color? _primary,
  final Color? _primaryDim,
  final Color? _onPrimary,
  final Color? _primaryContainer,
  final Color? _onPrimaryContainer,
  final Color? _primaryFixed,
  final Color? _primaryFixedDim,
  final Color? _onPrimaryFixed,
  final Color? _onPrimaryFixedVariant,
  final Color? _inversePrimary,
  final Color? _secondary,
  final Color? _secondaryDim,
  final Color? _onSecondary,
  final Color? _secondaryContainer,
  final Color? _onSecondaryContainer,
  final Color? _secondaryFixed,
  final Color? _secondaryFixedDim,
  final Color? _onSecondaryFixed,
  final Color? _onSecondaryFixedVariant,
  final Color? _tertiary,
  final Color? _tertiaryDim,
  final Color? _onTertiary,
  final Color? _tertiaryContainer,
  final Color? _onTertiaryContainer,
  final Color? _tertiaryFixed,
  final Color? _tertiaryFixedDim,
  final Color? _onTertiaryFixed,
  final Color? _onTertiaryFixedVariant,
  final Color? _error,
  final Color? _errorDim,
  final Color? _onError,
  final Color? _errorContainer,
  final Color? _onErrorContainer,
}) extends ResolvedDynamicColorScheme {
  this : super._();

  new(DynamicColorScheme baseScheme, DynamicScheme fallbackScheme)
    : this._(scheme: baseScheme, cache: .new(fallbackScheme));

  @override
  Brightness get brightness => _brightness ?? _scheme.brightness;

  @override
  Color get primaryPaletteKeyColor =>
      _primaryPaletteKeyColor ??
      _scheme.primaryPaletteKeyColor ??
      _cache.primaryPaletteKeyColor;

  @override
  Color get secondaryPaletteKeyColor =>
      _secondaryPaletteKeyColor ??
      _scheme.secondaryPaletteKeyColor ??
      _cache.secondaryPaletteKeyColor;

  @override
  Color get tertiaryPaletteKeyColor =>
      _tertiaryPaletteKeyColor ??
      _scheme.tertiaryPaletteKeyColor ??
      _cache.tertiaryPaletteKeyColor;

  @override
  Color get neutralPaletteKeyColor =>
      _neutralPaletteKeyColor ??
      _scheme.neutralPaletteKeyColor ??
      _cache.neutralPaletteKeyColor;

  @override
  Color get neutralVariantPaletteKeyColor =>
      _neutralVariantPaletteKeyColor ??
      _scheme.neutralVariantPaletteKeyColor ??
      _cache.neutralVariantPaletteKeyColor;

  @override
  Color get errorPaletteKeyColor =>
      _errorPaletteKeyColor ??
      _scheme.errorPaletteKeyColor ??
      _cache.errorPaletteKeyColor;

  @override
  Color get background =>
      _background ?? _scheme.background ?? _cache.background;

  @override
  Color get onBackground =>
      _onBackground ?? _scheme.onBackground ?? _cache.onBackground;

  @override
  Color get surface => _surface ?? _scheme.surface ?? _cache.surface;

  @override
  Color get surfaceDim =>
      _surfaceDim ?? _scheme.surfaceDim ?? _cache.surfaceDim;

  @override
  Color get surfaceBright =>
      _surfaceBright ?? _scheme.surfaceBright ?? _cache.surfaceBright;

  @override
  Color get surfaceContainerLowest =>
      _surfaceContainerLowest ??
      _scheme.surfaceContainerLowest ??
      _cache.surfaceContainerLowest;

  @override
  Color get surfaceContainerLow =>
      _surfaceContainerLow ??
      _scheme.surfaceContainerLow ??
      _cache.surfaceContainerLow;

  @override
  Color get surfaceContainer =>
      _surfaceContainer ?? _scheme.surfaceContainer ?? _cache.surfaceContainer;

  @override
  Color get surfaceContainerHigh =>
      _surfaceContainerHigh ??
      _scheme.surfaceContainerHigh ??
      _cache.surfaceContainerHigh;

  @override
  Color get surfaceContainerHighest =>
      _surfaceContainerHighest ??
      _scheme.surfaceContainerHighest ??
      _cache.surfaceContainerHighest;

  @override
  Color get onSurface => _onSurface ?? _scheme.onSurface ?? _cache.onSurface;

  @override
  Color get surfaceVariant =>
      _surfaceVariant ?? _scheme.surfaceVariant ?? _cache.surfaceVariant;

  @override
  Color get onSurfaceVariant =>
      _onSurfaceVariant ?? _scheme.onSurfaceVariant ?? _cache.onSurfaceVariant;

  @override
  Color get outline => _outline ?? _scheme.outline ?? _cache.outline;

  @override
  Color get outlineVariant =>
      _outlineVariant ?? _scheme.outlineVariant ?? _cache.outlineVariant;

  @override
  Color get inverseSurface =>
      _inverseSurface ?? _scheme.inverseSurface ?? _cache.inverseSurface;

  @override
  Color get inverseOnSurface =>
      _inverseOnSurface ?? _scheme.inverseOnSurface ?? _cache.inverseOnSurface;

  @override
  Color get shadow => _shadow ?? _scheme.shadow ?? _cache.shadow;

  @override
  Color get scrim => _scrim ?? _scheme.scrim ?? _cache.scrim;

  @override
  Color get surfaceTint =>
      _surfaceTint ?? _scheme.surfaceTint ?? _cache.surfaceTint;

  @override
  Color get primary => _primary ?? _scheme.primary ?? _cache.primary;

  @override
  Color get primaryDim =>
      _primaryDim ?? _scheme.primaryDim ?? _cache.primaryDim;

  @override
  Color get onPrimary => _onPrimary ?? _scheme.onPrimary ?? _cache.onPrimary;

  @override
  Color get primaryContainer =>
      _primaryContainer ?? _scheme.primaryContainer ?? _cache.primaryContainer;

  @override
  Color get onPrimaryContainer =>
      _onPrimaryContainer ??
      _scheme.onPrimaryContainer ??
      _cache.onPrimaryContainer;

  @override
  Color get primaryFixed =>
      _primaryFixed ?? _scheme.primaryFixed ?? _cache.primaryFixed;

  @override
  Color get primaryFixedDim =>
      _primaryFixedDim ?? _scheme.primaryFixedDim ?? _cache.primaryFixedDim;

  @override
  Color get onPrimaryFixed =>
      _onPrimaryFixed ?? _scheme.onPrimaryFixed ?? _cache.onPrimaryFixed;

  @override
  Color get onPrimaryFixedVariant =>
      _onPrimaryFixedVariant ??
      _scheme.onPrimaryFixedVariant ??
      _cache.onPrimaryFixedVariant;

  @override
  Color get inversePrimary =>
      _inversePrimary ?? _scheme.inversePrimary ?? _cache.inversePrimary;

  @override
  Color get secondary => _secondary ?? _scheme.secondary ?? _cache.secondary;

  @override
  Color get secondaryDim =>
      _secondaryDim ?? _scheme.secondaryDim ?? _cache.secondaryDim;

  @override
  Color get onSecondary =>
      _onSecondary ?? _scheme.onSecondary ?? _cache.onSecondary;

  @override
  Color get secondaryContainer =>
      _secondaryContainer ??
      _scheme.secondaryContainer ??
      _cache.secondaryContainer;

  @override
  Color get onSecondaryContainer =>
      _onSecondaryContainer ??
      _scheme.onSecondaryContainer ??
      _cache.onSecondaryContainer;

  @override
  Color get secondaryFixed =>
      _secondaryFixed ?? _scheme.secondaryFixed ?? _cache.secondaryFixed;

  @override
  Color get secondaryFixedDim =>
      _secondaryFixedDim ??
      _scheme.secondaryFixedDim ??
      _cache.secondaryFixedDim;

  @override
  Color get onSecondaryFixed =>
      _onSecondaryFixed ?? _scheme.onSecondaryFixed ?? _cache.onSecondaryFixed;

  @override
  Color get onSecondaryFixedVariant =>
      _onSecondaryFixedVariant ??
      _scheme.onSecondaryFixedVariant ??
      _cache.onSecondaryFixedVariant;

  @override
  Color get tertiary => _tertiary ?? _scheme.tertiary ?? _cache.tertiary;

  @override
  Color get tertiaryDim =>
      _tertiaryDim ?? _scheme.tertiaryDim ?? _cache.tertiaryDim;

  @override
  Color get onTertiary =>
      _onTertiary ?? _scheme.onTertiary ?? _cache.onTertiary;

  @override
  Color get tertiaryContainer =>
      _tertiaryContainer ??
      _scheme.tertiaryContainer ??
      _cache.tertiaryContainer;

  @override
  Color get onTertiaryContainer =>
      _onTertiaryContainer ??
      _scheme.onTertiaryContainer ??
      _cache.onTertiaryContainer;

  @override
  Color get tertiaryFixed =>
      _tertiaryFixed ?? _scheme.tertiaryFixed ?? _cache.tertiaryFixed;

  @override
  Color get tertiaryFixedDim =>
      _tertiaryFixedDim ?? _scheme.tertiaryFixedDim ?? _cache.tertiaryFixedDim;

  @override
  Color get onTertiaryFixed =>
      _onTertiaryFixed ?? _scheme.onTertiaryFixed ?? _cache.onTertiaryFixed;

  @override
  Color get onTertiaryFixedVariant =>
      _onTertiaryFixedVariant ??
      _scheme.onTertiaryFixedVariant ??
      _cache.onTertiaryFixedVariant;

  @override
  Color get error => _error ?? _scheme.error ?? _cache.error;

  @override
  Color get errorDim => _errorDim ?? _scheme.errorDim ?? _cache.errorDim;

  @override
  Color get onError => _onError ?? _scheme.onError ?? _cache.onError;

  @override
  Color get errorContainer =>
      _errorContainer ?? _scheme.errorContainer ?? _cache.errorContainer;

  @override
  Color get onErrorContainer =>
      _onErrorContainer ?? _scheme.onErrorContainer ?? _cache.onErrorContainer;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ResolvedDynamicColorSchemeWithFallback &&
          _scheme == other._scheme &&
          _cache == other._cache &&
          _brightness == other._brightness &&
          _primaryPaletteKeyColor == other._primaryPaletteKeyColor &&
          _secondaryPaletteKeyColor == other._secondaryPaletteKeyColor &&
          _tertiaryPaletteKeyColor == other._tertiaryPaletteKeyColor &&
          _neutralPaletteKeyColor == other._neutralPaletteKeyColor &&
          _neutralVariantPaletteKeyColor ==
              other._neutralVariantPaletteKeyColor &&
          _errorPaletteKeyColor == other._errorPaletteKeyColor &&
          _background == other._background &&
          _onBackground == other._onBackground &&
          _surface == other._surface &&
          _surfaceDim == other._surfaceDim &&
          _surfaceBright == other._surfaceBright &&
          _surfaceContainerLowest == other._surfaceContainerLowest &&
          _surfaceContainerLow == other._surfaceContainerLow &&
          _surfaceContainer == other._surfaceContainer &&
          _surfaceContainerHigh == other._surfaceContainerHigh &&
          _surfaceContainerHighest == other._surfaceContainerHighest &&
          _onSurface == other._onSurface &&
          _surfaceVariant == other._surfaceVariant &&
          _onSurfaceVariant == other._onSurfaceVariant &&
          _outline == other._outline &&
          _outlineVariant == other._outlineVariant &&
          _inverseSurface == other._inverseSurface &&
          _inverseOnSurface == other._inverseOnSurface &&
          _shadow == other._shadow &&
          _scrim == other._scrim &&
          _surfaceTint == other._surfaceTint &&
          _primary == other._primary &&
          _primaryDim == other._primaryDim &&
          _onPrimary == other._onPrimary &&
          _primaryContainer == other._primaryContainer &&
          _onPrimaryContainer == other._onPrimaryContainer &&
          _primaryFixed == other._primaryFixed &&
          _primaryFixedDim == other._primaryFixedDim &&
          _onPrimaryFixed == other._onPrimaryFixed &&
          _onPrimaryFixedVariant == other._onPrimaryFixedVariant &&
          _inversePrimary == other._inversePrimary &&
          _secondary == other._secondary &&
          _secondaryDim == other._secondaryDim &&
          _onSecondary == other._onSecondary &&
          _secondaryContainer == other._secondaryContainer &&
          _onSecondaryContainer == other._onSecondaryContainer &&
          _secondaryFixed == other._secondaryFixed &&
          _secondaryFixedDim == other._secondaryFixedDim &&
          _onSecondaryFixed == other._onSecondaryFixed &&
          _onSecondaryFixedVariant == other._onSecondaryFixedVariant &&
          _tertiary == other._tertiary &&
          _tertiaryDim == other._tertiaryDim &&
          _onTertiary == other._onTertiary &&
          _tertiaryContainer == other._tertiaryContainer &&
          _onTertiaryContainer == other._onTertiaryContainer &&
          _tertiaryFixed == other._tertiaryFixed &&
          _tertiaryFixedDim == other._tertiaryFixedDim &&
          _onTertiaryFixed == other._onTertiaryFixed &&
          _onTertiaryFixedVariant == other._onTertiaryFixedVariant &&
          _error == other._error &&
          _errorDim == other._errorDim &&
          _onError == other._onError &&
          _errorContainer == other._errorContainer &&
          _onErrorContainer == other._onErrorContainer;

  @override
  int get hashCode => Object.hash(
    Object.hash(
      Object.hash(
        Object.hash(
          _scheme,
          _cache,
          _brightness,
          _primaryPaletteKeyColor,
          _secondaryPaletteKeyColor,
          _tertiaryPaletteKeyColor,
          _neutralPaletteKeyColor,
          _neutralVariantPaletteKeyColor,
          _errorPaletteKeyColor,
          _background,
          _onBackground,
          _surface,
          _surfaceDim,
          _surfaceBright,
          _surfaceContainerLowest,
          _surfaceContainerLow,
          _surfaceContainer,
          _surfaceContainerHigh,
          _surfaceContainerHighest,
          _onSurface,
        ),
        _surfaceVariant,
        _onSurfaceVariant,
        _outline,
        _outlineVariant,
        _inverseSurface,
        _inverseOnSurface,
        _shadow,
        _scrim,
        _surfaceTint,
        _primary,
        _primaryDim,
        _onPrimary,
        _primaryContainer,
        _onPrimaryContainer,
        _primaryFixed,
        _primaryFixedDim,
        _onPrimaryFixed,
        _onPrimaryFixedVariant,
        _inversePrimary,
      ),
      _secondary,
      _secondaryDim,
      _onSecondary,
      _secondaryContainer,
      _onSecondaryContainer,
      _secondaryFixed,
      _secondaryFixedDim,
      _onSecondaryFixed,
      _onSecondaryFixedVariant,
      _tertiary,
      _tertiaryDim,
      _onTertiary,
      _tertiaryContainer,
      _onTertiaryContainer,
      _tertiaryFixed,
      _tertiaryFixedDim,
      _onTertiaryFixed,
      _onTertiaryFixedVariant,
      _error,
    ),
    _errorDim,
    _onError,
    _errorContainer,
    _onErrorContainer,
  );
}

extension DynamicColorSchemeToColorSchemeExtension
    on ResolvedDynamicColorScheme {
  ColorScheme toColorScheme({bool lazy = false}) => lazy
      ? _LazyColorScheme(this)
      : ColorScheme(
          brightness: brightness,
          // ignore: deprecated_member_use
          background: background,
          // ignore: deprecated_member_use
          onBackground: onBackground,
          surface: surface,
          surfaceDim: surfaceDim,
          surfaceBright: surfaceBright,
          surfaceContainerLowest: surfaceContainerLowest,
          surfaceContainerLow: surfaceContainerLow,
          surfaceContainer: surfaceContainer,
          surfaceContainerHigh: surfaceContainerHigh,
          surfaceContainerHighest: surfaceContainerHighest,
          onSurface: onSurface,
          // ignore: deprecated_member_use
          surfaceVariant: surfaceVariant,
          onSurfaceVariant: onSurfaceVariant,
          outline: outline,
          outlineVariant: outlineVariant,
          inverseSurface: inverseSurface,
          onInverseSurface: inverseOnSurface,
          shadow: shadow,
          scrim: scrim,
          surfaceTint: surfaceTint,
          primary: primary,
          onPrimary: onPrimary,
          primaryContainer: primaryContainer,
          onPrimaryContainer: onPrimaryContainer,
          primaryFixed: primaryFixed,
          primaryFixedDim: primaryFixedDim,
          onPrimaryFixed: onPrimaryFixed,
          onPrimaryFixedVariant: onPrimaryFixedVariant,
          inversePrimary: inversePrimary,
          secondary: secondary,
          onSecondary: onSecondary,
          secondaryContainer: secondaryContainer,
          onSecondaryContainer: onSecondaryContainer,
          secondaryFixed: secondaryFixed,
          secondaryFixedDim: secondaryFixedDim,
          onSecondaryFixed: onSecondaryFixed,
          onSecondaryFixedVariant: onSecondaryFixedVariant,
          tertiary: tertiary,
          onTertiary: onTertiary,
          tertiaryContainer: tertiaryContainer,
          onTertiaryContainer: onTertiaryContainer,
          tertiaryFixed: tertiaryFixed,
          tertiaryFixedDim: tertiaryFixedDim,
          onTertiaryFixed: onTertiaryFixed,
          onTertiaryFixedVariant: onTertiaryFixedVariant,
          error: error,
          onError: onError,
          errorContainer: errorContainer,
          onErrorContainer: onErrorContainer,
        );
}

final class const _LazyColorScheme(
  final ResolvedDynamicColorScheme _scheme, {
  final Brightness? _brightness,
  final Color? _background,
  final Color? _onBackground,
  final Color? _surface,
  final Color? _surfaceDim,
  final Color? _surfaceBright,
  final Color? _surfaceContainerLowest,
  final Color? _surfaceContainerLow,
  final Color? _surfaceContainer,
  final Color? _surfaceContainerHigh,
  final Color? _surfaceContainerHighest,
  final Color? _onSurface,
  final Color? _surfaceVariant,
  final Color? _onSurfaceVariant,
  final Color? _outline,
  final Color? _outlineVariant,
  final Color? _inverseSurface,
  final Color? _onInverseSurface,
  final Color? _shadow,
  final Color? _scrim,
  final Color? _surfaceTint,
  final Color? _primary,
  final Color? _onPrimary,
  final Color? _primaryContainer,
  final Color? _onPrimaryContainer,
  final Color? _primaryFixed,
  final Color? _primaryFixedDim,
  final Color? _onPrimaryFixed,
  final Color? _onPrimaryFixedVariant,
  final Color? _inversePrimary,
  final Color? _secondary,
  final Color? _onSecondary,
  final Color? _secondaryContainer,
  final Color? _onSecondaryContainer,
  final Color? _secondaryFixed,
  final Color? _secondaryFixedDim,
  final Color? _onSecondaryFixed,
  final Color? _onSecondaryFixedVariant,
  final Color? _tertiary,
  final Color? _onTertiary,
  final Color? _tertiaryContainer,
  final Color? _onTertiaryContainer,
  final Color? _tertiaryFixed,
  final Color? _tertiaryFixedDim,
  final Color? _onTertiaryFixed,
  final Color? _onTertiaryFixedVariant,
  final Color? _error,
  final Color? _onError,
  final Color? _errorContainer,
  final Color? _onErrorContainer,
}) with Diagnosticable implements ColorScheme {
  @override
  Brightness get brightness => _brightness ?? _scheme.brightness;

  @override
  Color get background => _background ?? _scheme.background;

  @override
  Color get onBackground => _onBackground ?? _scheme.onBackground;

  @override
  Color get surface => _surface ?? _scheme.surface;

  @override
  Color get surfaceDim => _surfaceDim ?? _scheme.surfaceDim;

  @override
  Color get surfaceBright => _surfaceBright ?? _scheme.surfaceBright;

  @override
  Color get surfaceContainerLowest =>
      _surfaceContainerLowest ?? _scheme.surfaceContainerLowest;

  @override
  Color get surfaceContainerLow =>
      _surfaceContainerLow ?? _scheme.surfaceContainerLow;

  @override
  Color get surfaceContainer => _surfaceContainer ?? _scheme.surfaceContainer;

  @override
  Color get surfaceContainerHigh =>
      _surfaceContainerHigh ?? _scheme.surfaceContainerHigh;

  @override
  Color get surfaceContainerHighest =>
      _surfaceContainerHighest ?? _scheme.surfaceContainerHighest;

  @override
  Color get onSurface => _onSurface ?? _scheme.onSurface;

  @override
  Color get surfaceVariant => _surfaceVariant ?? _scheme.surfaceVariant;

  @override
  Color get onSurfaceVariant => _onSurfaceVariant ?? _scheme.onSurfaceVariant;

  @override
  Color get outline => _outline ?? _scheme.outline;

  @override
  Color get outlineVariant => _outlineVariant ?? _scheme.outlineVariant;

  @override
  Color get inverseSurface => _inverseSurface ?? _scheme.inverseSurface;

  @override
  Color get onInverseSurface => _onInverseSurface ?? _scheme.inverseOnSurface;

  @override
  Color get shadow => _shadow ?? _scheme.shadow;

  @override
  Color get scrim => _scrim ?? _scheme.scrim;

  @override
  Color get surfaceTint => _surfaceTint ?? _scheme.surfaceTint;

  @override
  Color get primary => _primary ?? _scheme.primary;

  @override
  Color get onPrimary => _onPrimary ?? _scheme.onPrimary;

  @override
  Color get primaryContainer => _primaryContainer ?? _scheme.primaryContainer;

  @override
  Color get onPrimaryContainer =>
      _onPrimaryContainer ?? _scheme.onPrimaryContainer;

  @override
  Color get primaryFixed => _primaryFixed ?? _scheme.primaryFixed;

  @override
  Color get primaryFixedDim => _primaryFixedDim ?? _scheme.primaryFixedDim;

  @override
  Color get onPrimaryFixed => _onPrimaryFixed ?? _scheme.onPrimaryFixed;

  @override
  Color get onPrimaryFixedVariant =>
      _onPrimaryFixedVariant ?? _scheme.onPrimaryFixedVariant;

  @override
  Color get inversePrimary => _inversePrimary ?? _scheme.inversePrimary;

  @override
  Color get secondary => _secondary ?? _scheme.secondary;

  @override
  Color get onSecondary => _onSecondary ?? _scheme.onSecondary;

  @override
  Color get secondaryContainer =>
      _secondaryContainer ?? _scheme.secondaryContainer;

  @override
  Color get onSecondaryContainer =>
      _onSecondaryContainer ?? _scheme.onSecondaryContainer;

  @override
  Color get secondaryFixed => _secondaryFixed ?? _scheme.secondaryFixed;

  @override
  Color get secondaryFixedDim =>
      _secondaryFixedDim ?? _scheme.secondaryFixedDim;

  @override
  Color get onSecondaryFixed => _onSecondaryFixed ?? _scheme.onSecondaryFixed;

  @override
  Color get onSecondaryFixedVariant =>
      _onSecondaryFixedVariant ?? _scheme.onSecondaryFixedVariant;

  @override
  Color get tertiary => _tertiary ?? _scheme.tertiary;

  @override
  Color get onTertiary => _onTertiary ?? _scheme.onTertiary;

  @override
  Color get tertiaryContainer =>
      _tertiaryContainer ?? _scheme.tertiaryContainer;

  @override
  Color get onTertiaryContainer =>
      _onTertiaryContainer ?? _scheme.onTertiaryContainer;

  @override
  Color get tertiaryFixed => _tertiaryFixed ?? _scheme.tertiaryFixed;

  @override
  Color get tertiaryFixedDim => _tertiaryFixedDim ?? _scheme.tertiaryFixedDim;

  @override
  Color get onTertiaryFixed => _onTertiaryFixed ?? _scheme.onTertiaryFixed;

  @override
  Color get onTertiaryFixedVariant =>
      _onTertiaryFixedVariant ?? _scheme.onTertiaryFixedVariant;

  @override
  Color get error => _error ?? _scheme.error;

  @override
  Color get onError => _onError ?? _scheme.onError;

  @override
  Color get errorContainer => _errorContainer ?? _scheme.errorContainer;

  @override
  Color get onErrorContainer => _onErrorContainer ?? _scheme.onErrorContainer;

  @override
  ColorScheme copyWith({
    Brightness? brightness,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? surfaceDim,
    Color? surfaceBright,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? onSurface,
    Color? surfaceVariant,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? inverseSurface,
    Color? onInverseSurface,
    Color? shadow,
    Color? scrim,
    Color? surfaceTint,
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? primaryFixed,
    Color? primaryFixedDim,
    Color? onPrimaryFixed,
    Color? onPrimaryFixedVariant,
    Color? inversePrimary,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? secondaryFixed,
    Color? secondaryFixedDim,
    Color? onSecondaryFixed,
    Color? onSecondaryFixedVariant,
    Color? tertiary,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? tertiaryFixed,
    Color? tertiaryFixedDim,
    Color? onTertiaryFixed,
    Color? onTertiaryFixedVariant,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
  }) =>
      brightness != null &&
          background != null &&
          onBackground != null &&
          surface != null &&
          surfaceDim != null &&
          surfaceBright != null &&
          surfaceContainerLowest != null &&
          surfaceContainerLow != null &&
          surfaceContainer != null &&
          surfaceContainerHigh != null &&
          surfaceContainerHighest != null &&
          onSurface != null &&
          surfaceVariant != null &&
          onSurfaceVariant != null &&
          outline != null &&
          outlineVariant != null &&
          inverseSurface != null &&
          onInverseSurface != null &&
          shadow != null &&
          scrim != null &&
          surfaceTint != null &&
          primary != null &&
          onPrimary != null &&
          primaryContainer != null &&
          onPrimaryContainer != null &&
          primaryFixed != null &&
          primaryFixedDim != null &&
          onPrimaryFixed != null &&
          onPrimaryFixedVariant != null &&
          inversePrimary != null &&
          secondary != null &&
          onSecondary != null &&
          secondaryContainer != null &&
          onSecondaryContainer != null &&
          secondaryFixed != null &&
          secondaryFixedDim != null &&
          onSecondaryFixed != null &&
          onSecondaryFixedVariant != null &&
          tertiary != null &&
          onTertiary != null &&
          tertiaryContainer != null &&
          onTertiaryContainer != null &&
          tertiaryFixed != null &&
          tertiaryFixedDim != null &&
          onTertiaryFixed != null &&
          onTertiaryFixedVariant != null &&
          error != null &&
          onError != null &&
          errorContainer != null &&
          onErrorContainer != null
      ? ColorScheme(
          brightness: brightness,
          // ignore: deprecated_member_use
          background: background,
          // ignore: deprecated_member_use
          onBackground: onBackground,
          surface: surface,
          surfaceDim: surfaceDim,
          surfaceBright: surfaceBright,
          surfaceContainerLowest: surfaceContainerLowest,
          surfaceContainerLow: surfaceContainerLow,
          surfaceContainer: surfaceContainer,
          surfaceContainerHigh: surfaceContainerHigh,
          surfaceContainerHighest: surfaceContainerHighest,
          onSurface: onSurface,
          // ignore: deprecated_member_use
          surfaceVariant: surfaceVariant,
          onSurfaceVariant: onSurfaceVariant,
          outline: outline,
          outlineVariant: outlineVariant,
          inverseSurface: inverseSurface,
          onInverseSurface: onInverseSurface,
          shadow: shadow,
          scrim: scrim,
          surfaceTint: surfaceTint,
          primary: primary,
          onPrimary: onPrimary,
          primaryContainer: primaryContainer,
          onPrimaryContainer: onPrimaryContainer,
          primaryFixed: primaryFixed,
          primaryFixedDim: primaryFixedDim,
          onPrimaryFixed: onPrimaryFixed,
          onPrimaryFixedVariant: onPrimaryFixedVariant,
          inversePrimary: inversePrimary,
          secondary: secondary,
          onSecondary: onSecondary,
          secondaryContainer: secondaryContainer,
          onSecondaryContainer: onSecondaryContainer,
          secondaryFixed: secondaryFixed,
          secondaryFixedDim: secondaryFixedDim,
          onSecondaryFixed: onSecondaryFixed,
          onSecondaryFixedVariant: onSecondaryFixedVariant,
          tertiary: tertiary,
          onTertiary: onTertiary,
          tertiaryContainer: tertiaryContainer,
          onTertiaryContainer: onTertiaryContainer,
          tertiaryFixed: tertiaryFixed,
          tertiaryFixedDim: tertiaryFixedDim,
          onTertiaryFixed: onTertiaryFixed,
          onTertiaryFixedVariant: onTertiaryFixedVariant,
          error: error,
          onError: onError,
          errorContainer: errorContainer,
          onErrorContainer: onErrorContainer,
        )
      : brightness != null ||
            background != null ||
            onBackground != null ||
            surface != null ||
            surfaceDim != null ||
            surfaceBright != null ||
            surfaceContainerLowest != null ||
            surfaceContainerLow != null ||
            surfaceContainer != null ||
            surfaceContainerHigh != null ||
            surfaceContainerHighest != null ||
            onSurface != null ||
            surfaceVariant != null ||
            onSurfaceVariant != null ||
            outline != null ||
            outlineVariant != null ||
            inverseSurface != null ||
            onInverseSurface != null ||
            shadow != null ||
            scrim != null ||
            surfaceTint != null ||
            primary != null ||
            onPrimary != null ||
            primaryContainer != null ||
            onPrimaryContainer != null ||
            primaryFixed != null ||
            primaryFixedDim != null ||
            onPrimaryFixed != null ||
            onPrimaryFixedVariant != null ||
            inversePrimary != null ||
            secondary != null ||
            onSecondary != null ||
            secondaryContainer != null ||
            onSecondaryContainer != null ||
            secondaryFixed != null ||
            secondaryFixedDim != null ||
            onSecondaryFixed != null ||
            onSecondaryFixedVariant != null ||
            tertiary != null ||
            onTertiary != null ||
            tertiaryContainer != null ||
            onTertiaryContainer != null ||
            tertiaryFixed != null ||
            tertiaryFixedDim != null ||
            onTertiaryFixed != null ||
            onTertiaryFixedVariant != null ||
            error != null ||
            onError != null ||
            errorContainer != null ||
            onErrorContainer != null
      ? _LazyColorScheme(
          _scheme,
          brightness: brightness ?? _brightness,
          background: background ?? _background,
          onBackground: onBackground ?? _onBackground,
          surface: surface ?? _surface,
          surfaceDim: surfaceDim ?? _surfaceDim,
          surfaceBright: surfaceBright ?? _surfaceBright,
          surfaceContainerLowest:
              surfaceContainerLowest ?? _surfaceContainerLowest,
          surfaceContainerLow: surfaceContainerLow ?? _surfaceContainerLow,
          surfaceContainer: surfaceContainer ?? _surfaceContainer,
          surfaceContainerHigh: surfaceContainerHigh ?? _surfaceContainerHigh,
          surfaceContainerHighest:
              surfaceContainerHighest ?? _surfaceContainerHighest,
          onSurface: onSurface ?? _onSurface,
          surfaceVariant: surfaceVariant ?? _surfaceVariant,
          onSurfaceVariant: onSurfaceVariant ?? _onSurfaceVariant,
          outline: outline ?? _outline,
          outlineVariant: outlineVariant ?? _outlineVariant,
          inverseSurface: inverseSurface ?? _inverseSurface,
          onInverseSurface: onInverseSurface ?? _onInverseSurface,
          shadow: shadow ?? _shadow,
          scrim: scrim ?? _scrim,
          surfaceTint: surfaceTint ?? _surfaceTint,
          primary: primary ?? _primary,
          onPrimary: onPrimary ?? _onPrimary,
          primaryContainer: primaryContainer ?? _primaryContainer,
          onPrimaryContainer: onPrimaryContainer ?? _onPrimaryContainer,
          primaryFixed: primaryFixed ?? _primaryFixed,
          primaryFixedDim: primaryFixedDim ?? _primaryFixedDim,
          onPrimaryFixed: onPrimaryFixed ?? _onPrimaryFixed,
          onPrimaryFixedVariant:
              onPrimaryFixedVariant ?? _onPrimaryFixedVariant,
          inversePrimary: inversePrimary ?? _inversePrimary,
          secondary: secondary ?? _secondary,
          onSecondary: onSecondary ?? _onSecondary,
          secondaryContainer: secondaryContainer ?? _secondaryContainer,
          onSecondaryContainer: onSecondaryContainer ?? _onSecondaryContainer,
          secondaryFixed: secondaryFixed ?? _secondaryFixed,
          secondaryFixedDim: secondaryFixedDim ?? _secondaryFixedDim,
          onSecondaryFixed: onSecondaryFixed ?? _onSecondaryFixed,
          onSecondaryFixedVariant:
              onSecondaryFixedVariant ?? _onSecondaryFixedVariant,
          tertiary: tertiary ?? _tertiary,
          onTertiary: onTertiary ?? _onTertiary,
          tertiaryContainer: tertiaryContainer ?? _tertiaryContainer,
          onTertiaryContainer: onTertiaryContainer ?? _onTertiaryContainer,
          tertiaryFixed: tertiaryFixed ?? _tertiaryFixed,
          tertiaryFixedDim: tertiaryFixedDim ?? _tertiaryFixedDim,
          onTertiaryFixed: onTertiaryFixed ?? _onTertiaryFixed,
          onTertiaryFixedVariant:
              onTertiaryFixedVariant ?? _onTertiaryFixedVariant,
          error: error ?? _error,
          onError: onError ?? _onError,
          errorContainer: errorContainer ?? _errorContainer,
          onErrorContainer: onErrorContainer ?? _onErrorContainer,
        )
      : this;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(_LazyEnumProperty<Brightness>("brightness", () => brightness))
      ..add(_LazyColorProperty("background", () => background))
      ..add(_LazyColorProperty("onBackground", () => onBackground))
      ..add(_LazyColorProperty("surface", () => surface))
      ..add(_LazyColorProperty("surfaceDim", () => surfaceDim))
      ..add(_LazyColorProperty("surfaceBright", () => surfaceBright))
      ..add(
        _LazyColorProperty(
          "surfaceContainerLowest",
          () => surfaceContainerLowest,
        ),
      )
      ..add(
        _LazyColorProperty("surfaceContainerLow", () => surfaceContainerLow),
      )
      ..add(_LazyColorProperty("surfaceContainer", () => surfaceContainer))
      ..add(
        _LazyColorProperty("surfaceContainerHigh", () => surfaceContainerHigh),
      )
      ..add(
        _LazyColorProperty(
          "surfaceContainerHighest",
          () => surfaceContainerHighest,
        ),
      )
      ..add(_LazyColorProperty("onSurface", () => onSurface))
      ..add(_LazyColorProperty("surfaceVariant", () => surfaceVariant))
      ..add(_LazyColorProperty("onSurfaceVariant", () => onSurfaceVariant))
      ..add(_LazyColorProperty("outline", () => outline))
      ..add(_LazyColorProperty("outlineVariant", () => outlineVariant))
      ..add(_LazyColorProperty("inverseSurface", () => inverseSurface))
      ..add(_LazyColorProperty("onInverseSurface", () => onInverseSurface))
      ..add(_LazyColorProperty("shadow", () => shadow))
      ..add(_LazyColorProperty("scrim", () => scrim))
      ..add(_LazyColorProperty("surfaceTint", () => surfaceTint))
      ..add(_LazyColorProperty("primary", () => primary))
      ..add(_LazyColorProperty("onPrimary", () => onPrimary))
      ..add(_LazyColorProperty("primaryContainer", () => primaryContainer))
      ..add(_LazyColorProperty("onPrimaryContainer", () => onPrimaryContainer))
      ..add(_LazyColorProperty("primaryFixed", () => primaryFixed))
      ..add(_LazyColorProperty("primaryFixedDim", () => primaryFixedDim))
      ..add(_LazyColorProperty("onPrimaryFixed", () => onPrimaryFixed))
      ..add(
        _LazyColorProperty(
          "onPrimaryFixedVariant",
          () => onPrimaryFixedVariant,
        ),
      )
      ..add(_LazyColorProperty("inversePrimary", () => inversePrimary))
      ..add(_LazyColorProperty("secondary", () => secondary))
      ..add(_LazyColorProperty("onSecondary", () => onSecondary))
      ..add(_LazyColorProperty("secondaryContainer", () => secondaryContainer))
      ..add(
        _LazyColorProperty("onSecondaryContainer", () => onSecondaryContainer),
      )
      ..add(_LazyColorProperty("secondaryFixed", () => secondaryFixed))
      ..add(_LazyColorProperty("secondaryFixedDim", () => secondaryFixedDim))
      ..add(_LazyColorProperty("onSecondaryFixed", () => onSecondaryFixed))
      ..add(
        _LazyColorProperty(
          "onSecondaryFixedVariant",
          () => onSecondaryFixedVariant,
        ),
      )
      ..add(_LazyColorProperty("tertiary", () => tertiary))
      ..add(_LazyColorProperty("onTertiary", () => onTertiary))
      ..add(_LazyColorProperty("tertiaryContainer", () => tertiaryContainer))
      ..add(
        _LazyColorProperty("onTertiaryContainer", () => onTertiaryContainer),
      )
      ..add(_LazyColorProperty("tertiaryFixed", () => tertiaryFixed))
      ..add(_LazyColorProperty("tertiaryFixedDim", () => tertiaryFixedDim))
      ..add(_LazyColorProperty("onTertiaryFixed", () => onTertiaryFixed))
      ..add(
        _LazyColorProperty(
          "onTertiaryFixedVariant",
          () => onTertiaryFixedVariant,
        ),
      )
      ..add(_LazyColorProperty("error", () => error))
      ..add(_LazyColorProperty("onError", () => onError))
      ..add(_LazyColorProperty("errorContainer", () => errorContainer))
      ..add(_LazyColorProperty("onErrorContainer", () => onErrorContainer));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is _LazyColorScheme &&
          _scheme == other._scheme &&
          _brightness == other._brightness &&
          _background == other._background &&
          _onBackground == other._onBackground &&
          _surface == other._surface &&
          _surfaceDim == other._surfaceDim &&
          _surfaceBright == other._surfaceBright &&
          _surfaceContainerLowest == other._surfaceContainerLowest &&
          _surfaceContainerLow == other._surfaceContainerLow &&
          _surfaceContainer == other._surfaceContainer &&
          _surfaceContainerHigh == other._surfaceContainerHigh &&
          _surfaceContainerHighest == other._surfaceContainerHighest &&
          _onSurface == other._onSurface &&
          _surfaceVariant == other._surfaceVariant &&
          _onSurfaceVariant == other._onSurfaceVariant &&
          _outline == other._outline &&
          _outlineVariant == other._outlineVariant &&
          _inverseSurface == other._inverseSurface &&
          _onInverseSurface == other._onInverseSurface &&
          _shadow == other._shadow &&
          _scrim == other._scrim &&
          _surfaceTint == other._surfaceTint &&
          _primary == other._primary &&
          _onPrimary == other._onPrimary &&
          _primaryContainer == other._primaryContainer &&
          _onPrimaryContainer == other._onPrimaryContainer &&
          _primaryFixed == other._primaryFixed &&
          _primaryFixedDim == other._primaryFixedDim &&
          _onPrimaryFixed == other._onPrimaryFixed &&
          _onPrimaryFixedVariant == other._onPrimaryFixedVariant &&
          _inversePrimary == other._inversePrimary &&
          _secondary == other._secondary &&
          _onSecondary == other._onSecondary &&
          _secondaryContainer == other._secondaryContainer &&
          _onSecondaryContainer == other._onSecondaryContainer &&
          _secondaryFixed == other._secondaryFixed &&
          _secondaryFixedDim == other._secondaryFixedDim &&
          _onSecondaryFixed == other._onSecondaryFixed &&
          _onSecondaryFixedVariant == other._onSecondaryFixedVariant &&
          _tertiary == other._tertiary &&
          _onTertiary == other._onTertiary &&
          _tertiaryContainer == other._tertiaryContainer &&
          _onTertiaryContainer == other._onTertiaryContainer &&
          _tertiaryFixed == other._tertiaryFixed &&
          _tertiaryFixedDim == other._tertiaryFixedDim &&
          _onTertiaryFixed == other._onTertiaryFixed &&
          _onTertiaryFixedVariant == other._onTertiaryFixedVariant &&
          _error == other._error &&
          _onError == other._onError &&
          _errorContainer == other._errorContainer &&
          _onErrorContainer == other._onErrorContainer;

  @override
  int get hashCode => Object.hash(
    Object.hash(
      Object.hash(
        _brightness,
        _background,
        _onBackground,
        _surface,
        _surfaceDim,
        _surfaceBright,
        _surfaceContainerLowest,
        _surfaceContainerLow,
        _surfaceContainer,
        _surfaceContainerHigh,
        _surfaceContainerHighest,
        _onSurface,
        _surfaceVariant,
        _onSurfaceVariant,
        _outline,
        _outlineVariant,
        _inverseSurface,
        _onInverseSurface,
        _shadow,
        _scrim,
      ),
      _surfaceTint,
      _primary,
      _onPrimary,
      _primaryContainer,
      _onPrimaryContainer,
      _primaryFixed,
      _primaryFixedDim,
      _onPrimaryFixed,
      _onPrimaryFixedVariant,
      _inversePrimary,
      _secondary,
      _onSecondary,
      _secondaryContainer,
      _onSecondaryContainer,
      _secondaryFixed,
      _secondaryFixedDim,
      _onSecondaryFixed,
      _onSecondaryFixedVariant,
      _tertiary,
    ),
    _onTertiary,
    _tertiaryContainer,
    _onTertiaryContainer,
    _tertiaryFixed,
    _tertiaryFixedDim,
    _onTertiaryFixed,
    _onTertiaryFixedVariant,
    _error,
    _onError,
    _errorContainer,
    _onErrorContainer,
  );
}

class _LazyEnumProperty<T extends Enum?>(String super.name, super.computeValue)
    extends DiagnosticsProperty<T> {
  this : super.lazy();

  @override
  String valueToString({TextTreeConfiguration? parentConfiguration}) =>
      value?.name ?? "null";
}

class _LazyColorProperty(String super.name, super.computeValue)
    extends DiagnosticsProperty<Color> {
  this : super.lazy();

  @override
  Map<String, Object?> toJsonMap(DiagnosticsSerializationDelegate delegate) {
    final json = super.toJsonMap(delegate);
    if (value != null) {
      json["valueProperties"] = <String, Object>{
        "red": (value!.r * 255.0).round().clamp(0, 255),
        "green": (value!.g * 255.0).round().clamp(0, 255),
        "blue": (value!.b * 255.0).round().clamp(0, 255),
        "alpha": (value!.a * 255.0).round().clamp(0, 255),
      };
    }
    return json;
  }
}
