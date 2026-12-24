import 'dart:convert';

import 'package:fpdart/fpdart.dart';
import 'package:string_extensions/string_extensions.dart';
import 'package:xml2json/xml2json.dart';

import 'package:korea_data_core/src/index.dart'
    show DataPortalEither, DataPortalException;

/// Decodes raw JSON or XML payloads (via `xml2json` Parker format) into a
/// normalized `Map<String, dynamic>`, returning [DataPortalEither].
abstract final class Payload {
  /// Decodes a raw JSON or XML string [body] into a root JSON object map.
  static DataPortalEither<Map<String, dynamic>> decode(String body) {
    final trimmed = body.trim();
    if (trimmed.isBlank) {
      return Left(DataPortalException.parse('Response body is empty.'));
    }
    return trimmed.startsWith('<') ? _decodeXml(trimmed) : _decodeJson(trimmed);
  }

  /// Coerces an `int`, `num`, or numeric `String` (from `xml2json` Parker output)
  /// into an `int?`.
  static int? coerceInt(Object? value) => switch (value) {
    final int v => v,
    final num v => v.toInt(),
    final String s when !s.trim().isBlank =>
      int.tryParse(s.trim()) ?? double.tryParse(s.trim())?.toInt(),
    _ => null,
  };

  static DataPortalEither<Map<String, dynamic>> _decodeJson(String body) {
    try {
      final decoded = jsonDecode(body);
      return switch (decoded) {
        final Map<String, dynamic> map => Right(map),
        final Map map => Right(Map<String, dynamic>.from(map)),
        _ => Left(
          DataPortalException.parse('Root JSON value is not an object.'),
        ),
      };
    } on FormatException catch (e) {
      return Left(
        DataPortalException.parse(
          'Invalid JSON format: ${e.message}',
          cause: e,
        ),
      );
    }
  }

  static DataPortalEither<Map<String, dynamic>> _decodeXml(String body) {
    try {
      final transformer = Xml2Json()..parse(body);
      return _decodeJson(transformer.toParker());
    } on Object catch (e) {
      if (e is Error) rethrow;
      return Left(
        DataPortalException.parse('Invalid XML format: $e', cause: e),
      );
    }
  }
}
