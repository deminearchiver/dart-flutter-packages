## Unreleased

- Updated package dependencies.
  - Removed the unused `dart_style` dependency.
  - Upgraded `dart_keywords` to `^0.2.0` and migrated identifier sanitization to the new API.
  - Upgraded `dev:build_runner` to `^2.17.2`.
  - Upgraded `dev:freezed` to `^4.0.3` and regenerated Freezed code.
  - Upgraded `dev:json_serializable` to `^6.15.2`.
  - Upgraded `dev:test` to `^1.32.0`.

## 0.8.1

- Updated header directives emitted by the bindings generator.
  - Added `// coverage:ignore-file` to exclude generated bindings from code coverage.
  - Combined `// ignore_for_file:` directives into a single line and included `type=lint` and `type=warning` alongside `constant_identifier_names` and `non_constant_identifier_names`.

- Fixed trailing whitespace in comments emitted by the bindings generator.
  - Empty comment and documentation comment lines no longer emit a trailing space.
  - Unified comment and documentation comment generation to trim trailing whitespace while preserving leading indentation.

- Refactored internals of the bindings generator.
  - Replaced local comment helpers and raw `StringBuffer` writes with an internal extension type.
  - Writes indentation, comment markers, and content directly to the buffer to avoid intermediate string allocations and streamline cascaded output.

## 0.8.0

- Overhauled icon identifier sanitization to use uniform `$`-prefixing instead of natural-language numerals and `$`-suffixing.
  - Removed the natural-language number conversion system: identifiers starting with digits are now prefixed with `$`.
  - Dart reserved words and caller-reserved identifiers are now prefixed with `$` instead of suffixed.
  - Duplicate sanitized identifiers are now disambiguated by prefixing each subsequent duplicate with an additional `$`, while avoiding collisions with reserved and already-assigned identifiers.
  - Any characters invalid in Dart identifiers are now replaced with `_` before stripping leading underscores, preventing glyph names from producing private identifiers or invalid Dart syntax.

## 0.7.1+1

- Fixed package changelog rendering on Pub.
  - The changelog no longer includes detailed descriptions of added/updated variable axis tags.

## 0.7.1

- Updated `VariableAxisTag` generator script.
  - Added [PEP 723](https://peps.python.org/pep-0723/) inline script metadata requiring Python `>=3.11` and pinning `axisregistry==0.6.0` for reproducible execution.
  - The script now writes directly to `lib/src/types/variable_axis_tag.dart` (with optional `-o`/`--output` and `--stdout` flags) instead of only printing to standard output.
  - Integrated `dart format` directly into the script.
  - Prepended the `// GENERATED CODE - DO NOT MODIFY BY HAND` preamble to generated output.
  - Sorted generated axis constants deterministically by tag.
  - Normalized excessive whitespace in axis descriptions and blank doc comment lines, fixing a stray leading space in `VariableAxisTag.arrr` while preserving overall doc structure.

- Executed the generator script against `axisregistry==0.6.0` (upgraded from `0.4.20`).
  - No variable axes were added or removed (57 axes total).
  - Updated `VariableAxisTag.wdth` and `VariableAxisTag.xtra`.

## 0.7.0

- Overhauled numeric prefix conversion in icon identifier sanitization.
  - Numeric prefixes across the entire signed 64-bit Dart `int` range are now converted to standard American English numerals, replacing the previous `0..999` limit.
  - Generated identifiers for numbers `>= 100` now use standard English cardinals instead of colloquial forms or raw digit fallbacks.
  - Numeric prefixes exceeding the 64-bit `int` range now safely fall back to `$`-prefixing instead of throwing a `FormatException`.
  - Refactored the internal `intToNaturalLanguage()` utility to return `List<String>` and added unit tests covering the full `int` range.

- Migrated icon identifier sanitization from a hardcoded Dart reserved words list to [`package:dart_keywords`](https://pub.dev/packages/dart_keywords).
  - Reserved words are now sourced from `DartKeywords.forLatest()`.
  - Existing generated icon identifiers remain unchanged.
  - Added unit tests for identifier sanitization.
  - Added `dart_keywords` (`^0.1.1`) and `dev:test` (`^1.31.1`) dependencies.

## 0.6.1

- Updated `VariableAxisTag` generator script.
  - The extension type now has full documentation coverage.
  - Pre-defined axis constants now use the internal constructor, which avoids unnecessary assertions.
  - The generator script's output now matches Dart 3.13 code style, making formatting a no-op.
  - Added tag validity guards in the form of compile-time assertions in the generated code.

- Executed the generator script against `axisregistry==0.4.20`.
  - Added `VariableAxisTag.jitt`.

## 0.6.0

- Bumped minimum SDK version to Dart 3.13.
  - Refactored classes and extension types to use Dart 3.13 [primary constructors](https://dart.dev/language/primary-constructors) and [concise constructor syntax](https://dart.dev/language/constructors#concise-constructor-syntax).
  - Reformatted the library with [Dart 3.13 formatter changes](https://dart.dev/blog/announcing-dart-3-13#dart-formatter).

- Bumped dependency constraints.
  - `dart_style` to `^3.1.12`.
  - `freezed_annotation` to `^3.1.0`.
  - `harfbuzz_ffi` to `^0.5.0`.
  - `meta` to `^1.19.0`.
  - `woff2_ffi` to `^0.2.0`.
  - `dev:freezed` to `^4.0.0-dev.3`.

## 0.5.2

- Fixed mistakenly calculating WOFF2 uncompressed size for *some* non-WOFF2 fonts.
  - The issue was causing absurdly large allocations before the decompression would fail.
  - Adds a check for the [WOFF2 Header](https://www.w3.org/TR/WOFF2/#woff20Header) signature.
  - Now, non-WOFF2 fonts fill never get passed to the WOFF2 native library.

## 0.5.1

- Reduced unnecessary memory copies by utilizing Dart native finalizers.
  - Currently, this experimental change only applies to two use cases: decompressing a WOFF2 font before any processing, and compressing subset results to WOFF2.

- Migrated from `package:ffi` allocators to `package:ffi_leak_tracker` adaptive allocators.
  - This integration will help track potential native memory leaks.

- Added `fromJson()` and `toJson()` to `VariableAxisConstraint`.
  - Preparing for future file config support.

- Renamed type parameter from `ValueType` to `IdType` in `writeSubsets()` and `writeBindings()`.
  - This does not affect dependents in any way, but improves API clarity.

- Minor internal changes.

- Bumped the `harfbuzz_ffi` dependency to `0.4.2`.
  - Minimum version which supporst HarfBuzz experimental APIs for future use.

- Changed package path in monorepo (from `packages/icongen` to `packages/icons/icongen`).

## 0.5.0

- Renamed `bytes` parameter to `inputBytes` in `SubsetBuilder` and `buildSubsets()`.

- Replaced positional `subsetResult` parameter with named `inputBytes` parameter in `BindingsBuilder` and `BindingsEntry`.
  - They now accept raw font bytes directly instead of requiring a `SubsetResult` instance.

- Removed `fontFamily` and `iconGlyphs` properties from `SubsetResult`.
  - `SubsetResult` and `SubsetResultWithId` now only store the generated font subset `bytes`.
  - Removed `fontFamily` and `iconGlyphs` parameters from `SubsetBuilderResultFactory`.

- Migrated entry models (`SubsetEntry`, `BindingsEntry` and `WriteEntry`) away from Freezed data classes to standard immutable Dart classes.

- Added library-level documentation comment to `package:icongen`.

- Refactored internal low-level HarfBuzz and WOFF2 font parsing and extraction utilities into a shared internal library.

- Updated usage examples.

## 0.4.1

- Added WOFF2 support via the `woff2_ffi` package.
  - WOFF2 fonts are automatically decompressed before subsetting.
  - Font format (TTF / WOFF2) is preserved after subsetting.
  - You can use the `SubsetBuilder.forceSubset` property to override the output format.

- Added `SubsetBuilder.forceSubset` flag.
  - Defaults to `false`. Setting to `true` will enforce a subset even if it would be unnecessary.

- Updated `SubsetEntry` to support new `SubsetBuilder` parameters: `forceSubset` and `subsetFormat`.

- Added extension methods `SubsetBuilder.buildWithId()` and `BindingsBuilder.buildWithId()`.
  - They simplify creating `SubsetResultWithId` or `BindingsResultWithId` directly, without unnecessary intermediate `SubsetResult` or `BindingsResult`.

- Added utility `SubsetIdToResultMap<IdType>` and `BindingsIdToResultMap<IdType>` type aliases.
  - They can help when building from multiple font sources with different ID classes.

- Improved internal source file structure.

- Updated `.gitignore` to use the standard template.

- Clarified `uniXXXX` icon names filtration in the `0.4.0` changelog.

## 0.4.0+1

- Fixed grammar mistakes in the `0.4.0` changelog.

## 0.4.0

- Moved the main APIs away from being ID-aware.
  - Removed `generateFontSubsets` and `generateIconBindings` utility functions.
  - Removed automatic font loading functionality for maximum flexibility.
  - The low-level APIs are now fully synchronous, because they don't perform I/O operations anymore.
  - Renamed `FontSubsetBuilder` to `SubsetBuilder`, `IconBindingsBuilder` to `BindingsBuilder` and marked them as `@immutable`.
  - Renamed `SubsetAxisConstraint` to `VariableAxisConstraint`.
  - Removed type parameters from all low-level classes (`SubsetBuilder` and `SubsetResult` no longer accept an ID type parameter).

- Added mid-level utility functions to serve as replacements for the removed ID-based generator APIs.
  - `buildSubsets` and `buildIcons` build ID-mapped subsets and icons respectively, fully synchronously.
  - `SubsetEntry` (replacement for `SubsetOutput`) and `BindingsEntry` provide configuration for the build methods.
  - `SubsetResultWithId<IdType>` and `BindingsResultWithId<IdType>` represent the results of the build methods.
  - `writeSubsets` and `writeBindings` are small utility functions that help write the generated font subset bytes and icon bindings code to the file system. `WriteEntry<T>` serves as the main primitive for these functions.

- Added a new type to store predefined tags: `VariableAxisTag`.
  - This extension type is erased at runtime, meaning casts from `String` are safe for custom axis tags.
  - This class contains extensive metadata about each axis tag defined in the Google Fonts Axis Registry.
  - Added a Python script to generate the data automatically from the latest Google Fonts Axis Registry data.

- Removed the `tag` property from `VariableAxisConstraint`.
  - Constraints are now defined by a new type: `VariableAxisConstraints`, which is a `Map<VariableAxisTag, VariableAxisConstraint>` - prevents duplicate constraint issues.

- Migrated result models (i.e. `SubsetResult`, `BindingsResult`, etc.) away from Freezed data classes because they may store large amounts of data now (`Uint8List`, etc.).

- Icon names matching the following regular expression are now filtered out: `^u(ni)?[0-9a-fA-F]{4,}$`.

- Reviewed and fixed icon identifier sanitization logic.
  - Aligned the reserved keyword list with the Dart language specification.
  - The surrounding class name is now considered a reserved identifier.

- Enabled JSON serialization functionality for `VariableAxisConstraint` (deserialized based on the `type` field) and `IconGlyph`.

- Fixed `build_runner` builds failing if the `example` directory had generated icon bindings files which didn't belong to the package.

- Heavily improved internal file structure.

- Updated examples and README.

## 0.3.0

- Migrated away from discontinued `harfbuzz` dependency to `harfbuzz_ffi`, which has fully replaced the former package.
  - Removed discontinued `harfbuzz` dependency.
  - Bumped `harfbuzz_ffi` dependency to `^0.4.0`.

## 0.2.0

- The generator will now add `fontFamily` and `fontPackage` static constants to generated classes.
  - This information can be used when creating dynamic `IconData` instances at runtime.

- The generator will now add documentation comments to most of the generated declarations.

- The generator will now sanitize generated icon identifiers which match identifiers of other generated declarations (e.g. `fontFamily`, `fontPackage`, `forceCompileTimeTreeShaking`).
  - This should not affect most icon fonts.

- Disabled formatting in generated source code files.
  - This should reduce line count and improve clarity.

- Updated usage examples.

- Updated package README.

- Removed `code_builder` dependency due to unnecessary complexity.
  - Icon bindings generator now uses raw strings.

- Bumped `meta` dependency to `^0.18.0`.
  - Aligned with latest stable SDK pinned dependency constraint.

## 0.1.0

- Initial version.

- Added basic usage example.

- Cleaned up dependencies.
