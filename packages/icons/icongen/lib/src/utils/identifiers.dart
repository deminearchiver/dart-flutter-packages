import 'dart:collection';

import 'package:dart_keywords/dart_keywords.dart';
import 'package:meta/meta.dart';

final _invalidCharsRegExp = RegExp(r"[^a-zA-Z0-9_$]+");
final _leadingUnderscoresRegExp = RegExp(r"^_+");
final _validStartRegExp = RegExp(r"^[a-zA-Z$]");

@internal
String sanitizeIconIdentifier(
  String name, {
  Set<String> reservedIdentifiers = const {},
}) {
  // 1. Ensure the identifier contains only valid characters and is public.
  name = name.replaceAll(_invalidCharsRegExp, "_");
  name = name.replaceAll(_leadingUnderscoresRegExp, "");

  // 2. Prefix with `$` if empty, starting with an invalid character (e.g. a
  //    digit), or matching a Dart reserved word.
  if (!_validStartRegExp.hasMatch(name) ||
      DartKeywords.latest.byName(name)?.kind == .reserved) {
    name = "\$$name";
  }

  // 3. Prefix with one more `$` for each collision with reserved or previously
  //    used identifiers.
  while (reservedIdentifiers.contains(name)) {
    name = "\$$name";
  }

  return name;
}

@internal
Iterable<String> sanitizeIconIdentifiers(
  Iterable<String> names, {
  Set<String> reservedIdentifiers = const {},
}) sync* {
  final usedIdentifiers = HashSet<String>.of(reservedIdentifiers);
  for (final name in names) {
    final identifier = sanitizeIconIdentifier(
      name,
      reservedIdentifiers: usedIdentifiers,
    );
    usedIdentifiers.add(identifier);
    yield identifier;
  }
}
