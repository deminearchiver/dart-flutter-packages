import 'package:dart_keywords/dart_keywords.dart';
import 'package:icongen/src/utils/identifiers.dart';
import 'package:test/test.dart';

void main() {
  group("sanitizeIconIdentifier", () {
    final latestKeywords = DartKeywords.forLatest();

    test("escapes all Dart reserved words with a trailing dollar sign", () {
      final reservedWords = [
        for (final keyword in latestKeywords.allKeywords)
          if (keyword.reserveType == .reserved) keyword.name,
      ];

      expect(reservedWords, isNotEmpty);
      for (final word in reservedWords) {
        expect(
          sanitizeIconIdentifier(word),
          equals("$word\$"),
          reason: "Reserved word '$word' must be escaped.",
        );
      }
    });

    test("does not escape non-reserved Dart keywords", () {
      final nonReservedKeywords = [
        for (final keyword in latestKeywords.allKeywords)
          if (keyword.reserveType != .reserved) keyword.name,
      ];

      expect(nonReservedKeywords, isNotEmpty);
      for (final word in nonReservedKeywords) {
        expect(
          sanitizeIconIdentifier(word),
          equals(word),
          reason: "Non-reserved keyword '$word' is valid as a static field.",
        );
      }
    });

    test("matches Dart reserved words case-sensitively", () {
      for (final name in const [
        "Class",
        "CLASS",
        "Switch",
        "IF",
        "New",
        "Null",
        "True",
        "False",
        "function",
      ]) {
        expect(sanitizeIconIdentifier(name), equals(name));
      }
    });

    test("escapes caller-provided reserved identifiers", () {
      const reserved = {
        "MyIcons",
        "fontFamily",
        "fontPackage",
        "forceCompileTimeTreeShaking",
      };
      for (final name in reserved) {
        expect(
          sanitizeIconIdentifier(name, reservedIdentifiers: reserved),
          equals("$name\$"),
        );
      }
    });

    test(
      "normalizes leading underscores, separators, digits, and empty names",
      () {
        expect(sanitizeIconIdentifier("__switch"), equals(r"switch$"));
        expect(
          sanitizeIconIdentifier("arrow-back.filled"),
          equals("arrow_back_filled"),
        );
        expect(
          sanitizeIconIdentifier("3d_rotation"),
          equals("three_d_rotation"),
        );
        expect(sanitizeIconIdentifier("10k"), equals("ten_k"));
        expect(sanitizeIconIdentifier("100"), equals("one_hundred"));
        expect(sanitizeIconIdentifier("1000_icon"), equals(r"$1000_icon"));
        expect(sanitizeIconIdentifier(""), equals(r"$"));
      },
    );
  });
}
