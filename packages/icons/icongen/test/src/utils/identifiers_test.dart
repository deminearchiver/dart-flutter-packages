import 'package:dart_keywords/dart_keywords.dart';
import 'package:icongen/src/utils/identifiers.dart';
import 'package:test/test.dart';

void main() {
  group("intToNaturalLanguage", () {
    test("converts zero, ones, teens, and tens", () {
      expect(intToNaturalLanguage(0), equals(["zero"]));
      expect(intToNaturalLanguage(1), equals(["one"]));
      expect(intToNaturalLanguage(9), equals(["nine"]));
      expect(intToNaturalLanguage(10), equals(["ten"]));
      expect(intToNaturalLanguage(11), equals(["eleven"]));
      expect(intToNaturalLanguage(19), equals(["nineteen"]));
      expect(intToNaturalLanguage(20), equals(["twenty"]));
      expect(intToNaturalLanguage(21), equals(["twenty", "one"]));
      expect(intToNaturalLanguage(40), equals(["forty"]));
      expect(intToNaturalLanguage(42), equals(["forty", "two"]));
      expect(intToNaturalLanguage(99), equals(["ninety", "nine"]));
    });

    test("converts hundreds in standard American English without 'and'", () {
      expect(intToNaturalLanguage(100), equals(["one", "hundred"]));
      expect(intToNaturalLanguage(101), equals(["one", "hundred", "one"]));
      expect(intToNaturalLanguage(105), equals(["one", "hundred", "five"]));
      expect(intToNaturalLanguage(115), equals(["one", "hundred", "fifteen"]));
      expect(
        intToNaturalLanguage(123),
        equals(["one", "hundred", "twenty", "three"]),
      );
      expect(intToNaturalLanguage(360), equals(["three", "hundred", "sixty"]));
      expect(
        intToNaturalLanguage(999),
        equals(["nine", "hundred", "ninety", "nine"]),
      );
    });

    test("converts all short-scale boundaries up to quintillion", () {
      expect(intToNaturalLanguage(1000), equals(["one", "thousand"]));
      expect(intToNaturalLanguage(1001), equals(["one", "thousand", "one"]));
      expect(intToNaturalLanguage(1010), equals(["one", "thousand", "ten"]));
      expect(
        intToNaturalLanguage(1234),
        equals(["one", "thousand", "two", "hundred", "thirty", "four"]),
      );
      expect(intToNaturalLanguage(1000000), equals(["one", "million"]));
      expect(intToNaturalLanguage(1000000000), equals(["one", "billion"]));
      expect(intToNaturalLanguage(1000000000000), equals(["one", "trillion"]));
      expect(
        intToNaturalLanguage(1000000000000000),
        equals(["one", "quadrillion"]),
      );
      expect(
        intToNaturalLanguage(int.parse("1000000000000000000")),
        equals(["one", "quintillion"]),
      );
    });

    test("skips empty intermediate scale chunks", () {
      expect(intToNaturalLanguage(1000001), equals(["one", "million", "one"]));
      expect(
        intToNaturalLanguage(1001000),
        equals(["one", "million", "one", "thousand"]),
      );
      expect(
        intToNaturalLanguage(1000005000),
        equals(["one", "billion", "five", "thousand"]),
      );
      expect(
        intToNaturalLanguage(1234567890),
        equals([
          "one",
          "billion",
          "two",
          "hundred",
          "thirty",
          "four",
          "million",
          "five",
          "hundred",
          "sixty",
          "seven",
          "thousand",
          "eight",
          "hundred",
          "ninety",
        ]),
      );
    });

    test("converts negative integers using 'minus' prefix", () {
      expect(intToNaturalLanguage(-1), equals(["minus", "one"]));
      expect(intToNaturalLanguage(-19), equals(["minus", "nineteen"]));
      expect(intToNaturalLanguage(-42), equals(["minus", "forty", "two"]));
      expect(intToNaturalLanguage(-100), equals(["minus", "one", "hundred"]));
      expect(intToNaturalLanguage(-1000), equals(["minus", "one", "thousand"]));
      expect(
        intToNaturalLanguage(-1000001),
        equals(["minus", "one", "million", "one"]),
      );
      expect(
        intToNaturalLanguage(int.parse("-1000000000000000000")),
        equals(["minus", "one", "quintillion"]),
      );
    });

    test("converts exact 64-bit signed int min and max extremes", () {
      final intMax = int.parse("9223372036854775807");
      final intMinPlusOne = int.parse("-9223372036854775807");
      final intMin = int.parse("-9223372036854775808");

      const maxWords = <String>[
        "nine",
        "quintillion",
        "two",
        "hundred",
        "twenty",
        "three",
        "quadrillion",
        "three",
        "hundred",
        "seventy",
        "two",
        "trillion",
        "thirty",
        "six",
        "billion",
        "eight",
        "hundred",
        "fifty",
        "four",
        "million",
        "seven",
        "hundred",
        "seventy",
        "five",
        "thousand",
        "eight",
        "hundred",
        "seven",
      ];

      expect(intToNaturalLanguage(intMax), equals(maxWords));
      expect(
        intToNaturalLanguage(intMinPlusOne),
        equals(["minus", ...maxWords]),
      );
      expect(
        intToNaturalLanguage(intMin),
        equals(["minus", ...maxWords.sublist(0, maxWords.length - 1), "eight"]),
      );
    });

    test("returns fresh mutable lists of lowercase alphabetic tokens", () {
      final zeroWords = intToNaturalLanguage(0)..add("extra");
      expect(zeroWords, equals(["zero", "extra"]));
      expect(intToNaturalLanguage(0), equals(["zero"]));

      final wordPattern = RegExp(r"^[a-z]+$");
      for (final sample in <int>[
        0,
        1,
        21,
        123,
        1000,
        -42,
        int.parse("9223372036854775807"),
        int.parse("-9223372036854775808"),
      ]) {
        final words = intToNaturalLanguage(sample);
        expect(words, isNotEmpty);
        for (final word in words) {
          expect(wordPattern.hasMatch(word), isTrue, reason: "Token: '$word'");
        }
      }
    });
  });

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
        expect(
          sanitizeIconIdentifier("_123"),
          equals("one_hundred_twenty_three"),
        );
        expect(sanitizeIconIdentifier("_360"), equals("three_hundred_sixty"));
        expect(
          sanitizeIconIdentifier("1000_icon"),
          equals("one_thousand_icon"),
        );
        expect(
          sanitizeIconIdentifier("99999999999999999999_icon"),
          equals(r"$99999999999999999999_icon"),
        );
        expect(sanitizeIconIdentifier(""), equals(r"$"));
      },
    );
  });
}
