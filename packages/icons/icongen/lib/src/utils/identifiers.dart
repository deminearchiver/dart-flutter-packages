import 'package:dart_keywords/dart_keywords.dart';
import 'package:meta/meta.dart';

final _reservedWords = <String>{
  for (final keyword in DartKeywords.forLatest().allKeywords)
    if (keyword.reserveType == .reserved) keyword.name,
};

const _ones = <String>[
  "zero",
  "one",
  "two",
  "three",
  "four",
  "five",
  "six",
  "seven",
  "eight",
  "nine",
  "ten",
  "eleven",
  "twelve",
  "thirteen",
  "fourteen",
  "fifteen",
  "sixteen",
  "seventeen",
  "eighteen",
  "nineteen",
];

const _tens = <String>[
  "",
  "",
  "twenty",
  "thirty",
  "forty",
  "fifty",
  "sixty",
  "seventy",
  "eighty",
  "ninety",
];

// Scale names covering the full 64-bit range for Dart integers.
const _scales = <String>[
  "",
  "thousand",
  "million",
  "billion",
  "trillion",
  "quadrillion",
  "quintillion",
];

void _appendUnderThousand(List<String> words, int value) {
  assert(value > 0 && value < 1000);
  final hundreds = value ~/ 100;
  final remainder = value % 100;
  if (hundreds > 0) {
    words
      ..add(_ones[hundreds])
      ..add("hundred");
  }
  if (remainder == 0) return;
  if (remainder < 20) {
    words.add(_ones[remainder]);
  } else {
    final tens = remainder ~/ 10;
    final ones = remainder % 10;
    words.add(_tens[tens]);
    if (ones > 0) words.add(_ones[ones]);
  }
}

@internal
List<String> intToNaturalLanguage(int value) {
  if (value == 0) return [_ones[0]];

  if (value > 0 && value < 1000) {
    final words = <String>[];
    _appendUnderThousand(words, value);
    return words;
  }

  // Extract base-1000 chunks in the negative domain so that the minimum 64-bit
  // signed integer never overflows on negation. The "remainder()" method is
  // truncating and pairs with the "~/" operator, unlike the "%" operator.
  final chunks = <int>[];
  var remaining = value > 0 ? -value : value;
  while (remaining != 0) {
    chunks.add(-remaining.remainder(1000));
    remaining ~/= 1000;
  }

  final words = <String>[if (value < 0) "minus"];
  for (var i = chunks.length - 1; i >= 0; i--) {
    final chunk = chunks[i];
    if (chunk == 0) continue;
    _appendUnderThousand(words, chunk);
    if (i > 0) words.add(_scales[i]);
  }
  return words;
}

@internal
String sanitizeIconIdentifier(
  String name, {
  Set<String> reservedIdentifiers = const {},
}) {
  name = name.replaceAll(RegExp(r"^_+"), "");
  name = name.replaceAll("-", "_");
  name = name.replaceAll(".", "_");
  final match = RegExp(r"^(\d+)(.*)").firstMatch(name);
  if (match != null) {
    final numStr = match.group(1)!;
    final rest = match.group(2)!;
    final number = int.tryParse(numStr);
    if (number != null) {
      final words = intToNaturalLanguage(number).join("_");
      if (rest.isEmpty) {
        name = words;
      } else if (rest.startsWith("_")) {
        name = words + rest;
      } else {
        name = "${words}_$rest";
      }
    }
  }
  if (_reservedWords.contains(name) || reservedIdentifiers.contains(name)) {
    name = "$name\$";
  }
  if (RegExp(r"^\d").hasMatch(name) || name.isEmpty) {
    name = "\$$name";
  }
  return name;
}
