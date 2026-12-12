import 'dart:collection';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:ffi_leak_tracker/ffi_leak_tracker.dart';
import 'package:icongen/src/icongen.dart';
import 'package:meta/meta.dart';

@immutable
class const BindingsResult({required final String code}) {
  @override
  String toString() => "BindingsResult(code: $code)";

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is BindingsResult &&
          code == other.code;

  @override
  int get hashCode => Object.hash(runtimeType, code);
}

@internal
typedef BindingsBuilderResultFactory<ResultType extends Object?> =
    ResultType Function({required String code});

@immutable
final class const BindingsBuilder({
  required final Uint8List inputBytes,
  required final String className,
  final String? fontFamily,
  final String? fontPackage,
  final IconGlyph? forceTreeShakeIconGlyph,
}) {
  List<_Icon> _buildIcons(List<IconGlyph> iconGlyphs) {
    final uniqueIconGlyphs = _uniqueIconGlyphsByName(iconGlyphs);

    final identifiedIcons = _identifyIcons(
      uniqueIconGlyphs,
      reservedIdentifiers: <String>{
        // A class member can't have the same name as the enclosing class.
        className,
        // A class member can't share a name with another member.
        "fontFamily",
        if (fontPackage != null) "fontPackage",
        "forceCompileTimeTreeShaking",
      },
    );

    return identifiedIcons.toList(growable: false)
      ..sort((a, b) => a.identifier.compareTo(b.identifier));
  }

  @internal
  ResultType buildInternal<ResultType extends Object?>(
    BindingsBuilderResultFactory<ResultType> factory,
  ) => using((arena) {
    final (inputFormat, inputBlob) = createBlob(
      inputBytes,
      "Unsupported font format or failed to create hb_blob_t.",
      arena: arena,
    );

    final inputFace = createFace(
      inputBlob,
      "Unsupported font format or failed to create hb_face_t.",
      arena: arena,
    );

    final inputFont = createFont(
      inputFace,
      "Unsupported font format or failed to create hb_font_t.",
      arena: arena,
    );

    final fontFamily =
        this.fontFamily ??
        extractFontFamily(inputFace, arena: arena) ??
        className;

    final iconGlyphs = extractIconGlyphs(inputFont, arena: arena);

    final forceTreeShakeIconGlyph =
        this.forceTreeShakeIconGlyph ??
        extractSmallestIconGlyph(inputFont, iconGlyphs, arena: arena);

    final code = _generateCode(
      className: className,
      fontFamily: fontFamily,
      fontPackage: fontPackage,
      forceTreeShakeIconGlyph: forceTreeShakeIconGlyph,
      icons: _buildIcons(iconGlyphs),
    );

    // TODO: allow to configure formatting

    // final formatter = DartFormatter(languageVersion: .new(3, 12, 0));

    // String formattedCode;
    // try {
    //   formattedCode = formatter.format(rawCode);
    // } on Object {
    //   formattedCode = rawCode;
    // }

    return factory(code: code);
  }, adaptiveCalloc);

  BindingsResult build() => buildInternal(BindingsResult.new);
}

Iterable<IconGlyph> _uniqueIconGlyphsByName(
  Iterable<IconGlyph> iconGlyphs,
) sync* {
  final seen = HashSet<String>();
  for (final iconGlyph in iconGlyphs) {
    final name = iconGlyph.name;
    if (name == null || name.isEmpty || seen.add(name)) {
      yield iconGlyph;
    }
  }
}

Iterable<_Icon> _identifyIcons(
  Iterable<IconGlyph> iconGlyphs, {
  Set<String> reservedIdentifiers = const {},
}) sync* {
  final glyphs = iconGlyphs.toList(growable: false);
  final identifiers = sanitizeIconIdentifiers(
    glyphs.map((iconGlyph) {
      final hex = iconGlyph.codePoint.toRadixString(16);
      return iconGlyph.name ?? "\$${hex.toLowerCase()}";
    }),
    reservedIdentifiers: reservedIdentifiers,
  );
  final identifierIterator = identifiers.iterator;
  for (final iconGlyph in glyphs) {
    identifierIterator.moveNext();
    yield _Icon(
      codePoint: iconGlyph.codePoint,
      name: iconGlyph.name,
      identifier: identifierIterator.current,
    );
  }
}

String _generateCode({
  required String className,
  required String fontFamily,
  required String? fontPackage,
  required IconGlyph? forceTreeShakeIconGlyph,
  required List<_Icon> icons,
}) {
  final buffer = StringBuffer();

  void writeCommentLines(
    String marker,
    Iterable<String> lines, {
    int indent = 0,
  }) {
    final prefix = "${" " * indent}$marker";
    for (var line in lines) {
      line = line.trimRight();
      buffer.writeln(line.isEmpty ? prefix : "$prefix $line");
    }
  }

  void writeComments(Iterable<String> lines, {int indent = 0}) =>
      writeCommentLines("//", lines, indent: indent);

  void writeDocComments(Iterable<String> lines, {int indent = 0}) =>
      writeCommentLines("///", lines, indent: indent);

  // Top-level comments.
  {
    writeComments(const [
      "GENERATED CODE - DO NOT MODIFY BY HAND",
      "coverage:ignore-file",
      "ignore_for_file: type=lint, type=warning, constant_identifier_names, non_constant_identifier_names",
      "dart format off",
    ]);
  }

  // Library.

  {
    buffer.writeln();

    writeDocComments(const ["@docImport 'package:flutter/material.dart';"]);

    buffer.writeln("library;");
  }

  // Imports.
  {
    buffer
      ..writeln()
      ..writeln("import 'package:flutter/widgets.dart';");
  }

  // Class declaration.
  {
    // Class definition.
    {
      buffer.writeln();

      writeDocComments([
        "A set of $fontFamily icons.",
        "",
        "In release builds, the Flutter tool will tree shake out of bundled fonts",
        "the code points (or instances of [IconData]) which are not referenced from",
        "Dart app code. See the [staticIconProvider] annotation for more details.",
        "",
        "See also",
        "",
        " * [Icon], for showing icon glyphs from a font.",
        " * [IconTheme], which provides ambient configuration for icons.",
        " * [IconButton], for interactive icons.",
        " * [ImageIcon], for showing icons from [AssetImage]s or other [ImageProvider]s.",
      ]);

      buffer
        ..writeln("@staticIconProvider")
        ..writeln("abstract final class $className {");
    }

    // Font family declaration.
    {
      writeDocComments(const [
        "The font family from which glyph for the icon will be selected.",
      ], indent: 2);
      buffer.writeln("  static const String fontFamily = \"$fontFamily\";");
    }

    // Font package declaration.
    var fontPackageArgument = "";
    if (fontPackage != null) {
      fontPackageArgument = ", fontPackage: fontPackage";

      buffer.writeln();

      writeDocComments(const [
        "The name of the package from which the font family is included.",
        "",
        "The name is used by the [Icon] widget when configuring the [TextStyle] so",
        "that the given [fontFamily] is obtained from the appropriate asset.",
        "",
        "See also:",
        "",
        " * [TextStyle], which describes how to use fonts from other packages.",
      ], indent: 2);

      buffer.writeln("  static const String fontPackage = \"$fontPackage\";");
    }

    // Force tree shake declaration.
    if (forceTreeShakeIconGlyph != null) {
      buffer.writeln();

      // See: https://github.com/timmaffett/material_symbols_icons/blob/master/lib/symbols.dart
      writeDocComments(const [
        "This routine exists to FORCE TREE SHAKING of the icon fonts that",
        "may not be referenced at all within the application. This is required",
        "because tree shaking DOES NOT OCCUR for fonts that are never referenced,",
        "so having a this method FORCES a reference to the fonts - and invokes",
        "tree shaking for each of the three fonts. In this way any unused fonts",
        "are reduced to around 2k, which the icon tree shake will report",
        "as 100.0% reduction. (Tree shaking occurs when a *const* declaration",
        "to an IconData() class occurs.)",
        "",
        "NOTE: VERY IMPORTANT - the `@pragma('vm:entry-point')` annotation is",
        "REQUIRED and it is being used to force the dart compilation process",
        "to believe that this method is required and that it CAN NOT tree-shake",
        "this method when it never finds a call to it in the dart source code.",
      ], indent: 2);

      buffer
        ..writeln("  @pragma(\"vm:entry-point\")")
        ..writeln("  static void forceCompileTimeTreeShaking() {");

      {
        writeComments(const [
          "These variables must be declared as var to trigger tree shaking,",
          "when declared as const then the tree shaking is not triggered.",
          "These are references to one of the smallest glyphs we can include.",
        ], indent: 4);
      }

      {
        buffer.writeln();

        final hex = forceTreeShakeIconGlyph.codePoint.toRadixString(16);
        final name = forceTreeShakeIconGlyph.name ?? "U+${hex.toUpperCase()}";
        writeComments([
          "$fontFamily icon named \"$name\".",
          "ignore: prefer_final_locals, unused_local_variable",
        ], indent: 4);

        buffer.writeln(
          // Local variable: explicitly omit type.
          "    var forceTreeShake = const IconData("
          "0x${hex.toLowerCase()}, fontFamily: fontFamily$fontPackageArgument"
          ");",
        );
      }

      buffer.writeln("  }");
    }

    // Generated icons block.
    {
      // Begin generated icons marker.
      buffer.writeln();
      writeComments(const ["BEGIN GENERATED ICONS"], indent: 2);

      // Generated icons declarations.
      for (final icon in icons) {
        buffer.writeln();

        final hex = icon.codePoint.toRadixString(16);

        final name = icon.name ?? "U+${hex.toUpperCase()}";
        writeDocComments(["$fontFamily icon named \"$name\"."], indent: 2);

        buffer.writeln(
          // Property: explicitly specify type.
          "  static const IconData ${icon.identifier} = IconData("
          "0x${hex.toLowerCase()}, fontFamily: fontFamily$fontPackageArgument"
          ");",
        );
      }

      // End generated icons marker.
      buffer.writeln();
      writeComments(const ["END GENERATED ICONS"], indent: 2);
    }

    // Close class declaration.
    buffer.writeln("}");
  }

  return buffer.toString();
}

extension type const _Icon._(
  ({int codePoint, String? name, String identifier}) _,
) implements Object {
  const new({required int codePoint, String? name, required String identifier})
    : _ = (codePoint: codePoint, name: name, identifier: identifier);

  int get codePoint => _.codePoint;

  String? get name => _.name;

  String get identifier => _.identifier;
}
