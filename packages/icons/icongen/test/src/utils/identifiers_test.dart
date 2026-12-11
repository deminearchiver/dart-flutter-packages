import 'package:dart_keywords/dart_keywords.dart';
import 'package:icongen/src/utils/identifiers.dart';
import 'package:test/test.dart';

void main() {
  group("sanitizeIconIdentifier", () {
    final latestKeywords = DartKeywords.forLatest();

    test("prefixes all Dart reserved words with a leading dollar sign", () {
      final reservedWords = [
        for (final keyword in latestKeywords.allKeywords)
          if (keyword.reserveType == .reserved) keyword.name,
      ];

      expect(reservedWords, isNotEmpty);
      for (final word in reservedWords) {
        expect(
          sanitizeIconIdentifier(word),
          equals("\$$word"),
          reason: "Reserved word '$word' must be prefixed with '\$'.",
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

    test("prefixes caller-provided reserved identifiers with dollar sign", () {
      const reserved = {
        "MyIcons",
        "fontFamily",
        "fontPackage",
        "forceCompileTimeTreeShaking",
      };
      for (final name in reserved) {
        expect(
          sanitizeIconIdentifier(name, reservedIdentifiers: reserved),
          equals("\$$name"),
        );
      }
    });

    test("resolves cascading collisions with reserved identifiers", () {
      expect(
        sanitizeIconIdentifier(
          "fontFamily",
          reservedIdentifiers: const {"fontFamily", r"$fontFamily"},
        ),
        equals(r"$$fontFamily"),
      );
      expect(
        sanitizeIconIdentifier(
          "switch",
          reservedIdentifiers: const {r"$switch"},
        ),
        equals(r"$$switch"),
      );
      expect(
        sanitizeIconIdentifier("360", reservedIdentifiers: const {r"$360"}),
        equals(r"$$360"),
      );
    });

    test("prefixes numeric-leading identifiers with dollar sign", () {
      expect(sanitizeIconIdentifier("0"), equals(r"$0"));
      expect(sanitizeIconIdentifier("10k"), equals(r"$10k"));
      expect(sanitizeIconIdentifier("100"), equals(r"$100"));
      expect(sanitizeIconIdentifier("_123"), equals(r"$123"));
      expect(sanitizeIconIdentifier("_360"), equals(r"$360"));
      expect(sanitizeIconIdentifier("3d_rotation"), equals(r"$3d_rotation"));
      expect(sanitizeIconIdentifier("_3d_rotation"), equals(r"$3d_rotation"));
      expect(sanitizeIconIdentifier("1000_icon"), equals(r"$1000_icon"));
      expect(
        sanitizeIconIdentifier("99999999999999999999_icon"),
        equals(r"$99999999999999999999_icon"),
      );
    });

    test("preserves existing dollar-prefixed identifiers", () {
      expect(sanitizeIconIdentifier(r"$a0"), equals(r"$a0"));
      expect(sanitizeIconIdentifier(r"$20"), equals(r"$20"));
      expect(sanitizeIconIdentifier(r"$_foo"), equals(r"$_foo"));
      expect(sanitizeIconIdentifier(r"$"), equals(r"$"));
    });

    test("normalizes invalid characters, leading underscores, and empty", () {
      expect(sanitizeIconIdentifier("_home"), equals("home"));
      expect(sanitizeIconIdentifier("__switch"), equals(r"$switch"));
      expect(
        sanitizeIconIdentifier("arrow-back.filled"),
        equals("arrow_back_filled"),
      );
      expect(sanitizeIconIdentifier(".notdef"), equals("notdef"));
      expect(sanitizeIconIdentifier(".null"), equals(r"$null"));
      expect(sanitizeIconIdentifier("-360"), equals(r"$360"));
      expect(sanitizeIconIdentifier("--switch"), equals(r"$switch"));
      expect(sanitizeIconIdentifier("a + b / c"), equals("a_b_c"));
      expect(sanitizeIconIdentifier("café"), equals("caf_"));
      expect(sanitizeIconIdentifier("___"), equals(r"$"));
      expect(sanitizeIconIdentifier("---"), equals(r"$"));
      expect(sanitizeIconIdentifier(""), equals(r"$"));
    });

    test("always produces valid public non-reserved Dart identifiers", () {
      final validPublicIdentifier = RegExp(r"^[a-zA-Z$][a-zA-Z0-9_$]*$");
      final reservedWords = {
        for (final keyword in latestKeywords.allKeywords)
          if (keyword.reserveType == .reserved) keyword.name,
      };
      const reservedIdentifiers = {
        "MyIcons",
        "fontFamily",
        r"$fontFamily",
        r"$switch",
      };

      for (final raw in const [
        "",
        "_",
        "___",
        "---",
        "...",
        "   ",
        "0",
        "_360",
        "3d_rotation",
        ".notdef",
        ".null",
        "-home",
        "switch",
        "__switch",
        "fontFamily",
        r"$a0",
        "a + b / c",
        "✓",
        "café",
      ]) {
        final sanitized = sanitizeIconIdentifier(
          raw,
          reservedIdentifiers: reservedIdentifiers,
        );
        expect(
          validPublicIdentifier.hasMatch(sanitized),
          isTrue,
          reason: "Input '$raw' produced invalid identifier '$sanitized'.",
        );
        expect(reservedWords, isNot(contains(sanitized)));
        expect(reservedIdentifiers, isNot(contains(sanitized)));
      }
    });
  });

  group("sanitizeIconIdentifiers", () {
    test(
      "prefixes each subsequent duplicate with one additional dollar sign",
      () {
        expect(
          sanitizeIconIdentifiers(const ["home", "_home", "__home"]).toList(),
          equals([r"home", r"$home", r"$$home"]),
        );
        expect(
          sanitizeIconIdentifiers(const [
            "arrow-back",
            "arrow_back",
            "arrow.back",
          ]).toList(),
          equals([r"arrow_back", r"$arrow_back", r"$$arrow_back"]),
        );
        expect(
          sanitizeIconIdentifiers(const ["_360", "360", "-360"]).toList(),
          equals([r"$360", r"$$360", r"$$$360"]),
        );
        expect(
          sanitizeIconIdentifiers(const ["switch", "_switch", "__switch"])
              .toList(),
          equals([r"$switch", r"$$switch", r"$$$switch"]),
        );
        expect(
          sanitizeIconIdentifiers(const ["", "_", "___"]).toList(),
          equals([r"$", r"$$", r"$$$"]),
        );
      },
    );

    test("avoids cross-collisions with reserved and prior identifiers", () {
      expect(
        sanitizeIconIdentifiers(
          const ["fontFamily", "_fontFamily", "MyIcons", "_MyIcons"],
          reservedIdentifiers: const {"MyIcons", "fontFamily"},
        ).toList(),
        equals([r"$fontFamily", r"$$fontFamily", r"$MyIcons", r"$$MyIcons"]),
      );
      expect(
        sanitizeIconIdentifiers(const [r"$foo", "foo", "_foo"]).toList(),
        equals([r"$foo", r"foo", r"$$foo"]),
      );
      expect(
        sanitizeIconIdentifiers(const ["foo", "_foo", r"$foo"]).toList(),
        equals([r"foo", r"$foo", r"$$foo"]),
      );
    });

    test("guarantees unique valid public identifiers across mixed inputs", () {
      final results = sanitizeIconIdentifiers(
        const [
          "home",
          "_home",
          r"$home",
          "switch",
          "_switch",
          "360",
          "_360",
          ".notdef",
          "notdef",
          ".null",
          "null",
          "fontFamily",
          "_fontFamily",
          "",
          "___",
          "---",
        ],
        reservedIdentifiers: const {"MyIcons", "fontFamily"},
      ).toList();

      expect(results.toSet().length, equals(results.length));
      final validPublicIdentifier = RegExp(r"^[a-zA-Z$][a-zA-Z0-9_$]*$");
      for (final id in results) {
        expect(validPublicIdentifier.hasMatch(id), isTrue, reason: id);
      }
    });
  });
}
