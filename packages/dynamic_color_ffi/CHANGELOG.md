## 2.0.0

- Renamed the public package libraries.
  - Renamed `package:dynamic_color_ffi/dynamic_color_ffi.dart` to `package:dynamic_color_ffi/dynamic_color.dart`.
  - Renamed `package:dynamic_color_ffi/dynamic_color_ffi_platform_interface.dart` to `package:dynamic_color_ffi/dynamic_color_platform_interface.dart`, which now also exports `DynamicColorDefault`.
  - Configured `dartFileName: dynamic_color.dart` for the Android plugin in `pubspec.yaml`.

- Refactored `DynamicColor` and `DynamicColorPlatform` APIs.
  - Converted zero-argument methods on `DynamicColor`, `DynamicColorPlatform`, `DynamicColorDefault`, and `DynamicColorAndroid` into getters.
  - Added `dynamicColorScheme(Brightness brightness)` to `DynamicColorPlatform` (implemented in `DynamicColorDefault` and `DynamicColorAndroid`), and updated `DynamicColor.dynamicColorScheme()` to delegate to it.
  - Added `dynamicColorSchemeWithFallback(DynamicScheme fallbackScheme)` to `DynamicColor`, `DynamicColorPlatform`, `DynamicColorDefault`, and `DynamicColorAndroid` to resolve a platform dynamic color scheme against a fallback `DynamicScheme` from [`package:libmonet`](https://pub.dev/packages/libmonet), returning a `ResolvedDynamicColorScheme`.
  - Removed explicit `Platform.isAndroid` guards from `DynamicColorAndroid`.

- Redesigned `DynamicColorScheme` and introduced `ResolvedDynamicColorScheme`.
  - Removed `lib/src/types.dart` and moved `DynamicColorScheme` into `lib/src/dynamic_color_scheme.dart`.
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
  - Replaced boxed nullable `Int?` fields on the native `DynamicColorScheme` with primitive `@JvmField` `Int` fields using a sentinel value (`0`) for absent colors, eliminating per-field JNI `JInteger` allocations and releases.
  - Read Android system color resources directly from `android.R.color.system_*` via `ResourcesCompat.getColor()`, with cached reflection lookup on `android.R$color` and `resources.getIdentifier()` fallback for Android 17 (API 37+) color roles.
  - Dynamic color scheme extraction on Android now resolves system colors on API 34+ (Android 14+) and API 37+ (Android 17+); older API levels (including API 31–33) return an empty `DynamicColorScheme` with all `null` color roles, and native `DynamicColorPlugin.isDynamicColorAvailable()` currently returns `true` unconditionally.
  - Added native `DynamicTonalPalette` extraction for Android 12+ (API 31+, plus the error palette on API 35+), not yet exposed in the public Dart API.

- Modernized Android Gradle configuration and `jnigen` bindings generation.
  - Migrated Android build scripts from Groovy (`build.gradle`, `settings.gradle`) to Kotlin DSL (`build.gradle.kts`, `settings.gradle.kts`).
  - Upgraded Android Gradle Plugin to `9.3.1`, Kotlin to `2.4.20`, and the example Gradle wrapper to `9.5.0`, migrating to the `kotlin { compilerOptions { ... } }` DSL.
  - Migrated from `jnigen.yaml` to a Dart generator script in `tool/jnigen.dart` for `jnigen` 1.x, replacing `lib/src/jni_bindings.dart` with `lib/src/jni_bindings.g.dart`.

- Bumped minimum SDK versions to Dart `^3.14.0` and Flutter `>=3.50.0`.
  - Applied [primary constructors](https://dart.dev/language/primary-constructors), [concise constructor syntax](https://dart.dev/language/constructors#concise-constructor-syntax), and [dot shorthands](https://dart.dev/language/dot-shorthands) across the package.

- Updated package dependencies and linter configuration.
  - Added `libmonet` (`2.0.0-dev.24`) and `material_ui` (`^1.0.0`).
  - Removed the unused `meta` dependency.
  - Upgraded `jni` to `^1.2.1` and `jni_flutter` to `^1.1.0`.
  - Upgraded `jnigen` to `^1.1.1` and `deminearchiver_lints` to `^3.1.0`, migrating `analysis_options.yaml` to the new modular lint presets.

- Updated Pub workspace setup, example app, and package metadata.
  - Detached `dynamic_color_ffi` from the root repository workspace and configured it as its own [Pub workspace](https://dart.dev/tools/pub/workspaces), updating `example/pubspec.yaml` to depend on `^2.0.0` instead of a relative path dependency.
  - Replaced the placeholder FFI template in `example/lib/main.dart` with a working `material_ui` example demonstrating `DynamicColor.dynamicColorSchemeWithFallback(...).toColorScheme()` and `DynamicColor.isDynamicColorAvailable`.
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
