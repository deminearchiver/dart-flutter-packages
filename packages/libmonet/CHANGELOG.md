## 2.0.0

- Adapted changes and algorithms from upstream sources.
  - Added CMF Scheme in 2026 spec. ([`19ad665`](https://github.com/material-foundation/material-color-utilities/commit/19ad665aff08662e949f6759d34d65ba8acc1b83))
  - Refactor DynamicScheme to accept a list of source colors. ([`4578d0a`](https://github.com/material-foundation/material-color-utilities/commit/4578d0a1d40f1d17f1ca6f34cc9c484bea8f0a9d))
  - Updated background for on-fixed colors in ColorSpec2026. ([`91da30d`](https://github.com/material-foundation/material-color-utilities/commit/91da30d89e70c3dc9575ec71a1ebe8874d881f29))
  - Adjust chroma calculation in ColorSpec2025 for yellow hues at tone 99. ([`1a34bd2`](https://github.com/material-foundation/material-color-utilities/commit/1a34bd2d696a5dd669beca679546ad72209d0937))
  - Updated PrimaryContainer color calculation for Expressive dark mode. ([`ec7c4da`](https://github.com/material-foundation/material-color-utilities/commit/ec7c4da3e0774264275377cd6b7687474bad577a))
  - Fixed an upstream issue of `AndroidDynamicColors.clockSecond` and `AndroidDynamicColors.weatherTemp` having a medium contrast of `70`, when it should've been `7`.
  - Added `surfaceEffect0`, `surfaceEffect1`, `surfaceEffect2`, `surfaceEffect3`, `surfaceEffect4`, and `surfaceEffect0Fallback` color roles representing translucent surfaces with background effects to `AndroidDynamicColors`.
  - Added `genWidget` color role for Generative UX widgets to `AndroidDynamicColors`.
  - Added documentation comments to all color roles in `AndroidDynamicColors`.
  - Added `SchemeClock` and `SchemeClockVibrant` to the `android_color_utilities` library.
  - Added `Cam16.getInt()` and `Cam16.getIntInViewingConditions()` to the `material_color_utilities` library.
  - Added support for energy color generation via the new `EnergyColors` utility. Implementation is experimental as it is based on an internal version of the upstream library.

- Added a default `libmonet` library which exports all members from the other libraries.

- Renamed `android_dynamic_colors` library to `android_color_utilities`.

- Massively refactored `DynamicScheme` (including deviations from upstream).
  - Removed custom palette key colors support from `DynamicScheme`.
  - Replaced `sourceColorHct` with `sourceColor` of type `TonalPaletteSourceColor`.
  - Renamed `DynamicScheme.fromPalettesOrKeyColors()` to `DynamicScheme.withDefaults()`.
  - All `DynamicScheme.withDefaults()` and `Scheme*` constructor parameters are now optional (`isDark` defaults to `false` as per `md.sys.color` token defaults).
  - Implemented complex fallback logic for `isDark`, `platform` and `specVersion`.
  - Added `DynamicScheme.raw()` constructor for creating potentially logically impossible scheme configurations.
  - Removed ARGB dynamic color value getters from the class and replaced with extension methods instead: `MaterialDynamicSchemeColorsExtension` and `AndroidDynamicSchemeColorsExtension` (on `DynamicScheme`).

- Refactored `DynamicColor` and made `const` optimizations to the dynamic color system.
  - Converted `DynamicColor` into an `@immutable` `abstract class` with a `const` default generative constructor, replacing closure-based fields (`palette`, `tone`, `chromaMultiplier`, `background`, `secondBackground`, `contrastCurve`, `toneDeltaPair`, and `opacity`) with overridable methods.
  - Replaced the closure-based `DynamicColor()` constructor with the `const DynamicColor.custom()` factory constructor.
  - Replaced `DynamicColor.extendSpecVersion()` with the `const DynamicColor.extended()` factory constructor.
  - Added `DynamicColor.fromHct()` factory constructor.
  - Removed `DynamicColor.copyWith()`, `DynamicColor.getInitialToneFromBackground()`, and the internal per-instance HCT cache in `DynamicColor.getHct()`.
  - Migrated all dynamic color definitions in `ColorSpec2021`, `ColorSpec2025`, and `ColorSpec2026` to `const` `DynamicColor` subclasses and top-level `const` instances.

- Removed `ColorSpecs` in favor of `ColorSpec.fromSpecVersion()` factory constructor.

- Added `ContrastCurve.identity` constant (`ContrastCurve(-1.0, 0.0, 0.5, 1.0)`).

- Changed returns types of functions that work with color spaces from `List<double>` to use [Dart records](https://dart.dev/language/records).
  - This affects some helpers from `ColorUtils` and other classes.

- Removed `MathUtils.matrixMultiply` and inlined matrix calculations.
  - The function was able to only multiply 3-component vectors with matrices.
  - It was removed as part of moving away from `List<double>`.

- Merged `MathUtils.clampInt(...)` and `MathUtils.clampDouble(...)` into `MathUtils.clamp()`.
  - The new implementation is generic, allowing to use either `int` or `double` type.
  - Moved the value parameter to the front of the argument list.

- Optimized and merged `MathUtils.sanitizeDegreesInt()` and `MathUtils.sanitizeDegreesDouble()` into `MathUtils.sanitizeDegrees()`.
  - The new implementation is generic, allowing to use either `int` or `double` type.
  - Eliminated an unneeded negative input check, because [Dart modulo operator is euclidean](https://api.flutter.dev/flutter/dart-core/num/operator_modulo.html).

- Changed `PointerProvider` to have a generic parameter instead of a `List<double>`.
  - Now, `PointerProviderLab` implements `PointerProvider<(double, double, double)>`.

- Added `year` property to `SpecVersion` and implemented `Comparable<SpecVersion>` in order to make spec versions orderable.

- Improved caching of colors in `MaterialDynamicColors` and `AndroidDynamicColors`.

- Fixed `SchemeFidelity` passing `Variant.vibrant` instead of `Variant.fidelity` to `DynamicScheme`.

- Fixed `ToneDeltaPair.hashCode` hashing `roleA` twice instead of including `roleB`.

- Aligned the library with Dart best practices.
  - Renamed `TemperatureCache.getComplement()` to `TemperatureCache.complement` and made it a getter.
  - Changed `Score.score()` positional parameters to be named instead.
  - Made `Hct` immutable to avoid issues with value equality in collections: removed `hue`, `chroma` and `tone` setters and added a new `copyWith` method.
  - Renamed `ViewingConditions.srgb` to `ViewingConditions.sRgb`.

- Bumped minimum SDK version to Dart 3.13.
  - Applied [dot shorthands](https://dart.dev/language/dot-shorthands), [primary constructors](https://dart.dev/language/primary-constructors) and [concise constructor syntax](https://dart.dev/language/constructors#concise-constructor-syntax) throughout the source code of the library.
  - Reformatted the library with [Dart 3.13 formatter changes](https://dart.dev/blog/announcing-dart-3-13#dart-formatter).

- Added generated example schemes in CSS and Figma formats.

- Refactored internal file structure (breaks source code imports).
  - Converted `color_spec_2021.dart`, `color_spec_2025.dart`, and `color_spec_2026.dart` into `part` files of `color_spec.dart`.

- Other minor changes.

## 1.2.0

- Inlined more utility functions.

- Removed `MathUtils.signum` in favor of `num.sign`.

- Addressed linter feedback.

- Code style updates.

- Upgraded dependencies.

## 1.1.2

- Made sure Flutter-specific directories get ignored when publishing the package.

## 1.1.1

- Deprecated `MathUtils.signum` in favor of `num.sign`.

## 1.1.0

- Added caching to `MaterialDynamicColors` which prevents the class from being const-constructable.

- Removed redundant libraries which were partials of `material_color_utilities`.

- Publicly exposed `ColorSpec2021` and `ColorSpec2025` classes.

- Introduced a new library `android_dynamic_colors` which contains a `AndroidDynamicColors` class which is a port of [`com.android.systemui.monet.CustomDynamicColors`](https://cs.android.com/android/_/android/platform/frameworks/libs/systemui/+/ca0ae237ed2d67f5b05f2572ddbcc6e10b550b92:monet/src/com/android/systemui/monet/CustomDynamicColors.java).

- Fixed incorrect Dart class delegation by replacing it with plain inheritance in `ColorSpec2025`.

- Refactored the library internally to improve code style and readability.

- Updated `analysis_options.yaml` to ensure correct lint rules are being used during development.

- Updated `.gitignore` to match other workspace packages.

## 1.0.0

- Initial version.
