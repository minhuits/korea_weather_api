import 'package:error_guard/error_guard.dart';
import 'package:error_guard_fpdart/error_guard_fpdart.dart';
import 'package:fpdart/fpdart.dart';
import 'package:luthor/luthor.dart';

import 'package:korea_data_core/src/index.dart'
    show
        DataPortalConfig,
        DataPortalEither,
        DataPortalException,
        DataPortalResponse,
        DataType,
        PaginationInfo,
        Payload,
        ResponseHeader;

/// Parses decoded Korean Public Data Portal response envelopes into
/// [DataPortalResponse] using a pure `Either.flatMap` pipeline.
abstract final class ResponseEnvelope {
  static final _headerSchema = l.schema({
    'resultCode': l.string().min(1).required(),
    'resultMsg': l.string().required(),
  });

  /// Functional parsing entrypoint returning [DataPortalEither] of [DataPortalResponse].
  static DataPortalEither<DataPortalResponse<T>> parse<T>({
    required String body,
    required DataType requestedType,
    required T Function(Map<String, dynamic> json) fromJson,
  }) {
    return Payload.decode(body)
        .flatMap(_rejectGatewayError)
        .flatMap(_extractResponseObject)
        .flatMap(
          (responseObj) => _parseHeader(responseObj).flatMap(
            (header) => _parseBody(
              responseObj['body'],
              header: header,
              requestedType: requestedType,
              fromJson: fromJson,
            ),
          ),
        );
  }

  /// Throwing convenience wrapper around [parse].
  static DataPortalResponse<T> parseOrThrow<T>({
    required String body,
    required DataType requestedType,
    required T Function(Map<String, dynamic> json) fromJson,
  }) {
    return parse(
      body: body,
      requestedType: requestedType,
      fromJson: fromJson,
    ).getOrElse((exception) => throw exception);
  }

  static DataPortalEither<Map<String, dynamic>> _rejectGatewayError(
    Map<String, dynamic> rootMap,
  ) {
    return switch (rootMap) {
      {'OpenAPI_ServiceResponse': {'cmmMsgHeader': final Map header}} => Left(
        DataPortalException.api(
          resultCode: header['returnReasonCode']?.toString() ?? '99',
          resultMessage:
              header['returnAuthMsg']?.toString() ??
              header['errMsg']?.toString() ??
              'Gateway error',
        ),
      ),
      {'OpenAPI_ServiceResponse': final Map _} => Left(
        DataPortalException.api(
          resultCode: '99',
          resultMessage: 'Unknown OpenAPI gateway error.',
        ),
      ),
      _ => Right(rootMap),
    };
  }

  static DataPortalEither<Map<String, dynamic>> _extractResponseObject(
    Map<String, dynamic> rootMap,
  ) {
    return switch (rootMap['response']) {
      final Map<String, dynamic> map => Right(map),
      final Map map => Right(Map<String, dynamic>.from(map)),
      _ => Left(
        DataPortalException.parse(
          'Missing or invalid "response" object in payload.',
        ),
      ),
    };
  }

  static DataPortalEither<ResponseHeader> _parseHeader(
    Map<String, dynamic> responseObj,
  ) {
    final headerRaw = responseObj['header'];
    if (headerRaw is! Map) {
      return Left(
        DataPortalException.parse('Missing or invalid "response.header".'),
      );
    }

    final normalized = <String, dynamic>{
      'resultCode': headerRaw['resultCode']?.toString().trim() ?? '',
      'resultMsg': headerRaw['resultMsg']?.toString() ?? '',
    };
    if (_headerSchema.validate(normalized) case ValidationFailure(
      :final messages,
    )) {
      return Left(
        DataPortalException.parse(
          'Invalid response header: ${messages.firstOrNull ?? 'missing resultCode'}',
        ),
      );
    }

    final header = ResponseHeader(
      resultCode: normalized['resultCode'] as String,
      resultMessage: normalized['resultMsg'] as String,
    );

    return header.toCustomEitherIf<DataPortalException>(
      (value) => value.resultCode != DataPortalConfig.normalResultCode,
      (value) => DataPortalException.api(
        resultCode: value.resultCode,
        resultMessage: value.resultMessage,
      ),
    );
  }

  static DataPortalEither<DataPortalResponse<T>> _parseBody<T>(
    Object? bodyRaw, {
    required ResponseHeader header,
    required DataType requestedType,
    required T Function(Map<String, dynamic> json) fromJson,
  }) {
    if (bodyRaw is! Map) {
      return Right(
        DataPortalResponse<T>(
          header: header,
          pagination: const PaginationInfo(
            pageNo: 1,
            numOfRows: 0,
            totalCount: 0,
          ),
          dataType: requestedType,
          items: const [],
        ),
      );
    }

    final pagination = PaginationInfo(
      pageNo: Payload.coerceInt(bodyRaw['pageNo']) ?? 1,
      numOfRows: Payload.coerceInt(bodyRaw['numOfRows']) ?? 0,
      totalCount: Payload.coerceInt(bodyRaw['totalCount']) ?? 0,
    );

    final actualDataType = DataType.fromString(
      bodyRaw['dataType']?.toString(),
      fallback: requestedType,
    );

    return _deserializeItems(_extractItemList(bodyRaw['items']), fromJson).map(
      (items) => DataPortalResponse<T>(
        header: header,
        pagination: pagination,
        dataType: actualDataType,
        items: List.unmodifiable(items),
      ),
    );
  }

  static DataPortalEither<List<T>> _deserializeItems<T>(
    List<Map<String, dynamic>> rawItems,
    T Function(Map<String, dynamic> json) fromJson,
  ) =>
      FpErrorGuard.run(
        () => [for (final raw in rawItems) fromJson(raw)],
        prefix: 'DataPortal',
        errorMessage: const ErrorMessage('Failed to deserialize item.'),
      ).mapLeft(
        (exception) => switch (exception.cause) {
          final DataPortalException portal => portal,
          _ => DataPortalException.parse(
            'Failed to deserialize item: ${exception.cause ?? exception}',
            cause: exception.cause ?? exception,
          ),
        },
      );

  static List<Map<String, dynamic>> _extractItemList(Object? itemsNode) {
    return switch (itemsNode) {
      final List list =>
        list.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList(),
      final Map map => switch (map['item']) {
        final List list =>
          list
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList(),
        final Map single => [Map<String, dynamic>.from(single)],
        _ => const [],
      },
      _ => const [],
    };
  }
}
