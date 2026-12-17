## 2.0.0

- Renamed the public package libraries.
  - Renamed `package:dynamic_color_ffi/dynamic_color_ffi.dart` to `package:dynamic_color_ffi/dynamic_color.dart`.
  - Renamed `package:dynamic_color_ffi/dynamic_color_ffi_platform_interface.dart` to `package:dynamic_color_ffi/dynamic_color_platform_interface.dart`, which now also exports `DynamicColorDefault`.

- Refactored `DynamicColor` and `DynamicColorPlatform` APIs.
  - Converted zero-argument methods on `DynamicColor`, `DynamicColorPlatform`, `DynamicColorDefault`, and `DynamicColorAndroid` into getters.
  - Added `dynamicColorScheme(Brightness brightness)` to `DynamicColorPlatform` (implemented in `DynamicColorDefault` and `DynamicColorAndroid`), and updated `DynamicColor.dynamicColorScheme()` to delegate to it.
  - Added `dynamicColorSchemeWithFallback(DynamicScheme fallbackScheme)` to `DynamicColor`, `DynamicColorPlatform`, `DynamicColorDefault`, and `DynamicColorAndroid` to resolve a platform dynamic color scheme against a fallback `DynamicScheme` from [`package:libmonet`](https://pub.dev/packages/libmonet), returning a `ResolvedDynamicColorScheme`.
  - Added a fallback web plugin registration using `DynamicColorDefault`.
  - Removed explicit `Platform.isAndroid` guards from `DynamicColorAndroid`.

- Redesigned `DynamicColorScheme` and introduced `ResolvedDynamicColorScheme`.
  - Replaced `const DynamicColorScheme.from()` with the unnamed `const DynamicColorScheme()` factory constructor and made the generative constructor private (`DynamicColorScheme._()`).
  - Annotated `DynamicColorScheme` with `@immutable` and mixed in `Diagnosticable`.
  - Fixed `brightness` being omitted from `DynamicColorScheme.operator ==`.
  - Added 8 Android system color role properties to `DynamicColorScheme`: `controlActivated`, `controlNormal`, `controlHighlight`, `textPrimaryInverse`, `textSecondaryAndTertiaryInverse`, `textPrimaryInverseDisableOnly`, `textSecondaryAndTertiaryInverseDisabled`, and `textHintInverse`.
  - Added `DynamicColorScheme.resolve(DynamicScheme fallbackScheme)` returning a `ResolvedDynamicColorScheme` that lazily resolves and caches missing color roles from the fallback `DynamicScheme`.
  - Introduced `ResolvedDynamicColorScheme` (`@immutable`, `Diagnosticable`) with a `const ResolvedDynamicColorScheme()` factory constructor and non-null `Color` getters for all Material dynamic color roles.
  - Added `DynamicColorSchemeToColorSchemeExtension` on `ResolvedDynamicColorScheme` providing `toColorScheme({bool lazy = false})` to convert into a [`package:material_ui`](https://pub.dev/packages/material_ui) `ColorScheme` (eagerly or via a lazy `ColorScheme` implementation).

- Rewrote the Android native implementation and JNI bridge.
  - Changed the Android namespace, group, manifest package, and Kotlin package from `dev.deminearchiver.dynamic_color_ffi` to `io.qzz.deminearchiver.dynamic_color_ffi`.
  - Removed the `com.google.android.material:material` Gradle dependency, `android/consumer-rules.pro`, bundled `res/values*/colors.xml` color tables, and Kotlin CAM/HCT utilities (`Cam.kt`, `CamUtils.kt`, `Frame.kt`, `HCTSolver.kt`).
  - Replaced boxed nullable fields with primitive fields using a sentinel value for absent colors, eliminating per-field JNI allocations and releases.
  - Read Android system color resources directly, with cached reflection lookup and fallback for Android 17 (API 37+) color roles.
  - Dynamic color scheme extraction on Android now resolves system colors on API 34+ (Android 14+) and API 37+ (Android 17+); older API levels (including API 31–33) return an empty `DynamicColorScheme` with all `null` color roles.

- Modernized Android Gradle configuration and `jnigen` bindings generation.
  - Migrated Android build scripts from Groovy to Kotlin DSL.
  - Upgraded Android Gradle Plugin to `9.3.1`, Kotlin to `2.4.20`, and the example Gradle wrapper to `9.5.0`.
  - Migrated from `jnigen.yaml` to a Dart generator script for `jnigen` 1.x.

- Bumped minimum SDK versions to Dart `^3.14.0` and Flutter `>=3.50.0`.
  - Applied [primary constructors](https://dart.dev/language/primary-constructors), [concise constructor syntax](https://dart.dev/language/constructors#concise-constructor-syntax), and [dot shorthands](https://dart.dev/language/dot-shorthands) across the package.

- Updated package dependencies and linter configuration.
  - Added `libmonet` (`2.0.0-dev.24`) and `material_ui` (`^1.0.0`).
  - Removed the unused `meta` dependency.
  - Upgraded `jni` to `^1.3.0` and `jni_flutter` to `^1.1.1`.
  - Upgraded `jnigen` to `^1.1.1` and `deminearchiver_lints` to `^3.1.0`, migrating `analysis_options.yaml` to the new modular lint presets.

- Updated Pub workspace setup, example app, and package metadata.
  - Detached the library from the root repository workspace and configured it as its own [Pub workspace](https://dart.dev/tools/pub/workspaces), updating `example/pubspec.yaml` to depend on `^2.0.0` instead of a relative path dependency.
  - Replaced the placeholder FFI template in `example/lib/main.dart` with a working `material_ui` example.
  - Updated the copyright year in `LICENSE` to 2026.

## 1.1.2

- Fixed absent `jni_flutter` dynamic library in release mode by upgrading `jni_flutter` to `1.0.1`.
- Fixed missing color roles: `surface`, `outline`, `shadow`, `scrim`, `primary`, `error` and `onError`.

## 1.1.1

- Fixed JNI `DoubleReleaseError` when trying to obtain a dynamic color scheme.

## 1.1.0

- Flutter JNI support is now stable:
  - Upgrade `jni` to `1.0.0`
  - Added `jni_flutter` dependency
  - Upgraded `jnigen` to `0.16.0`

## 1.0.2

- Updated example SDK version constraints.

## 1.0.1

- Updated package metadata.

## 1.0.0

- Initial version.
