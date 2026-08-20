// Dart imports:
import 'dart:math';

class PasswordGenerator {

  static const String lowerCaseCharacters = 'abcdefghijklmnopqrstuvwxyz';
  static const String upperCaseCharacters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const String numberCharacters = '0123456789';
  static const String specialCharacters = '!"#\$%&()*+,-./:;<=>?@[]^_{|}~';
  static const String ambiguousCharacters = 'lI1O0';

  static const int minLength = 1;

  static String generate({
    int length = 20,
    bool useLowerCase = true,
    bool useUpperCase = true,
    bool useNumbers = true,
    bool useSpecialCharacters = true,
    bool avoidAmbiguousCharacters = false,
    Random? random}) {

    random ??= Random.secure();

    if (length < minLength) {

      length = minLength;

    }

    List<String> characterSets = [];

    if (useLowerCase) {

      characterSets.add(lowerCaseCharacters);

    }

    if (useUpperCase) {

      characterSets.add(upperCaseCharacters);

    }

    if (useNumbers) {

      characterSets.add(numberCharacters);

    }

    if (useSpecialCharacters) {

      characterSets.add(specialCharacters);

    }

    if (characterSets.isEmpty) {

      characterSets.add(lowerCaseCharacters);

    }

    if (avoidAmbiguousCharacters) {

      characterSets = characterSets
          .map((characterSet) => characterSet
              .split('')
              .where((character) => !ambiguousCharacters.contains(character))
              .join())
          .where((characterSet) => characterSet.isNotEmpty)
          .toList();

    }

    List<String> passwordCharacters = [];

    // ensure every selected character set is represented at least once
    for (String characterSet in characterSets) {

      if (passwordCharacters.length < length) {

        passwordCharacters
            .add(characterSet[random.nextInt(characterSet.length)]);

      }

    }

    String allCharacters = characterSets.join();

    while (passwordCharacters.length < length) {

      passwordCharacters
          .add(allCharacters[random.nextInt(allCharacters.length)]);

    }

    passwordCharacters.shuffle(random);

    return passwordCharacters.join();

  }

}
