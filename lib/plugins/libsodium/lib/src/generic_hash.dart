// Dart imports:
import 'dart:convert';
import 'dart:typed_data';

// Package imports:
import 'package:ffi/ffi.dart';

// Project imports:
import 'sodium.dart';

// Package imports:
// ignore_for_file: depend_on_referenced_packages

/// Computes a fixed-length fingerprint for an arbitrary long message using the BLAKE2b algorithm.
class GenericHash {
  /// Generates a random key for use with generic hashing.
  static Uint8List randomKey() => Sodium.cryptoGenerichashKeygen();

  /// Computes a generic hash of specified length for given value and optional key.
  static Uint8List hash(Uint8List value, {Uint8List? key, int? outlen}) {
    outlen ??= Sodium.cryptoGenerichashBytes;
    return Sodium.cryptoGenerichash(outlen, value, key);
  }

  /// Computes a generic hash of specified length for given string value and optional key.
  static Uint8List hashString(String value, {Uint8List? key, int? outlen}) =>
      hash(utf8.encoder.convert(value), key: key, outlen: outlen);

  /// Computes a generic hash of specified length for given stream of byte values and optional key.
  static Future<Uint8List> hashStream(Stream<Uint8List> stream,
      {Uint8List? key, int? outlen}) async {
    outlen ??= Sodium.cryptoGenerichashBytes;
    final state = Sodium.cryptoGenerichashInit(key, outlen);
    try {
      await for (var value in stream) {
        Sodium.cryptoGenerichashUpdate(state, value);
      }
      return Sodium.cryptoGenerichashFinal(state, outlen);
    } finally {
      calloc.free(state);
    }
  }

  /// Computes a generic hash of specified length for given stream of string values and optional key.
  static Future<Uint8List> hashStrings(Stream<String> stream,
      {Uint8List? key, int? outlen}) async {
    outlen ??= Sodium.cryptoGenerichashBytes;
    final state = Sodium.cryptoGenerichashInit(key, outlen);
    try {
      await for (var value in stream) {
        Sodium.cryptoGenerichashUpdate(state, utf8.encoder.convert(value));
      }
      return Sodium.cryptoGenerichashFinal(state, outlen);
    } finally {
      calloc.free(state);
    }
  }
}
