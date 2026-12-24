import 'dart:convert';

import 'package:error_guard/error_guard.dart';
import 'package:error_guard_fpdart/error_guard_fpdart.dart';
import 'package:fpdart/fpdart.dart';
import 'package:string_extensions/string_extensions.dart';
import 'package:xml2json/xml2json.dart';

import 'package:korea_data_core/src/index.dart'
    show DataPortalEither, DataPortalException;

/// Decodes raw JSON or XML payloads (via `xml2json` Parker format) into a
/// normalized `Map<String, dynamic>`, returning [DataPortalEither].
abstract final class Payload {
  /// Decodes a raw JSON or XML string [body] into a root JSON object map.
  static DataPortalEither<Map<String, dynamic>> decode(String body) => body
      .trim()
      .toCustomEitherIf<DataPortalException>(
        (text) => text.isBlank,
        (_) => DataPortalException.parse('Response body is empty.'),
      )
      .flatMap(
        (trimmed) => trimmed.startsWith('<')
            ? _decodeXml(trimmed)
            : _decodeJson(trimmed),
      );

  /// Coerces an `int`, `num`, or numeric `String` (from `xml2json` Parker output)
  /// into an `int?`.
  static int? coerceInt(Object? value) => switch (value) {
    final int number => number,
    final num number => number.toInt(),
    final String text when !text.trim().isBlank =>
      int.tryParse(text.trim()) ?? double.tryParse(text.trim())?.toInt(),
    _ => null,
  };

  static DataPortalEither<Map<String, dynamic>> _decodeJson(String body) =>
      FpErrorGuard.run(
            () => jsonDecode(body),
            prefix: 'DataPortal',
            errorMessage: const ErrorMessage('Invalid JSON format.'),
          )
          .mapLeft(_toParseException)
          .flatMap(
            (decoded) => switch (decoded) {
              final Map<String, dynamic> map => Right(map),
              final Map map => Right(Map<String, dynamic>.from(map)),
              _ => DataPortalException.parse(
                'Root JSON value is not an object.',
              ).toLeft(),
            },
          );

  static DataPortalEither<Map<String, dynamic>> _decodeXml(String body) =>
      FpErrorGuard.run(
        () {
          final transformer = Xml2Json()..parse(body);
          return transformer.toParker();
        },
        prefix: 'DataPortal',
        errorMessage: const ErrorMessage('Invalid XML format.'),
      ).mapLeft(_toParseException).flatMap(_decodeJson);

  static DataPortalException _toParseException(
    CheckedException<Object?> exception,
  ) => switch (exception.cause) {
    final DataPortalException portal => portal,
    _ => DataPortalException.parse(
      '${exception.message.english} ${exception.cause ?? ''}'.trim(),
      cause: exception.cause ?? exception,
    ),
  };
}
