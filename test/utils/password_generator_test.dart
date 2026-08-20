// Dart imports:
import 'dart:math';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:nextcloud_password_client/utils/password_generator.dart';

void main() {
  test('generates password with requested length', () {
    expect(PasswordGenerator.generate(length: 8).length, 8);
    expect(PasswordGenerator.generate(length: 20).length, 20);
    expect(PasswordGenerator.generate(length: 64).length, 64);
  });

  test('clamps invalid length to the minimum', () {
    expect(PasswordGenerator.generate(length: 0).length,
        PasswordGenerator.minLength);
    expect(PasswordGenerator.generate(length: -5).length,
        PasswordGenerator.minLength);
  });

  test('contains at least one character of every selected character set', () {
    for (int i = 0; i < 100; i++) {
      String password = PasswordGenerator.generate(length: 8);

      expect(password.split('').any(
          (c) => PasswordGenerator.lowerCaseCharacters.contains(c)), true);
      expect(password.split('').any(
          (c) => PasswordGenerator.upperCaseCharacters.contains(c)), true);
      expect(password.split('').any(
          (c) => PasswordGenerator.numberCharacters.contains(c)), true);
      expect(password.split('').any(
          (c) => PasswordGenerator.specialCharacters.contains(c)), true);
    }
  });

  test('only uses characters from the selected character sets', () {
    for (int i = 0; i < 100; i++) {
      String password = PasswordGenerator.generate(
          length: 30,
          useUpperCase: false,
          useNumbers: false,
          useSpecialCharacters: false);

      expect(
          password.split('').every(
              (c) => PasswordGenerator.lowerCaseCharacters.contains(c)),
          true);
    }
  });

  test('falls back to lowercase letters when nothing is selected', () {
    String password = PasswordGenerator.generate(
        length: 30,
        useLowerCase: false,
        useUpperCase: false,
        useNumbers: false,
        useSpecialCharacters: false);

    expect(password.length, 30);
    expect(
        password
            .split('')
            .every((c) => PasswordGenerator.lowerCaseCharacters.contains(c)),
        true);
  });

  test('avoids ambiguous characters when requested', () {
    for (int i = 0; i < 100; i++) {
      String password =
          PasswordGenerator.generate(length: 64, avoidAmbiguousCharacters: true);

      expect(
          password.split('').any(
              (c) => PasswordGenerator.ambiguousCharacters.contains(c)),
          false);
    }
  });

  test('generates different passwords on every call', () {
    expect(PasswordGenerator.generate() == PasswordGenerator.generate(), false);
  });

  test('is reproducible with a seeded random source', () {
    expect(PasswordGenerator.generate(random: Random(42)),
        PasswordGenerator.generate(random: Random(42)));
  });
}
