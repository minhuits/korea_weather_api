import 'package:error_guard/error_guard.dart';
import 'package:error_guard_fpdart/error_guard_fpdart.dart';

/// Convenient [TaskEither] alias for public data portal operations.
typedef KoreaDataTask<R> = CustomGuardTaskEither<KoreaDataException, R>;

/// Convenient [Either] alias for synchronous public data portal operations.
typedef KoreaDataEither<R> = CustomGuardEither<KoreaDataException, R>;

/// High-level category for [KoreaDataException].
enum KoreaDataErrorType {
  /// Network connectivity, DNS, socket, or timeout failure.
  network('네트워크 연결 또는 시간 초과 오류'),

  /// Non-2xx HTTP status response from the gateway.
  http('HTTP 상태 코드 오류'),

  /// Public Data Portal API-level or gateway error (`resultCode != "00"`).
  api('공공데이터포털 API 오류'),

  /// Failed to parse JSON/XML payload or unexpected response schema.
  parse('응답 데이터 파싱 오류'),

  /// Invalid caller-supplied request parameters.
  validation('요청 파라미터 검증 오류');

  const KoreaDataErrorType(this.description);

  /// Human-readable Korean description of the error category.
  final String description;
}

/// Standardized Korean Public Data Portal (`data.go.kr`) Open API error codes.
enum KoreaDataApiErrorCode {
  applicationError('01', '어플리케이션 에러'),
  dbError('02', '데이터베이스 에러'),
  noData('03', '데이터 없음'),
  httpError('04', 'HTTP 에러'),
  serviceTimeout('05', '서비스 연결 실패'),
  invalidRequestParameter('10', '잘못된 요청 파라미터'),
  noMandatoryRequestParameters('11', '필수 요청 파라미터 누락'),
  noOpenApiService('12', '해당 오픈API 서비스가 없거나 폐기됨'),
  serviceAccessDenied('20', '서비스 접근 거부'),
  temporarilyDisabledServiceKey('21', '일시적으로 사용할 수 없는 서비스 키'),
  limitedNumberOfServiceRequestsExceeded('22', '서비스 요청 제한 횟수 초과'),
  serviceKeyIsNotRegistered('30', '등록되지 않은 서비스 키'),
  deadlineHasExpired('31', '기한 만료된 서비스 키'),
  unregisteredIp('32', '등록되지 않은 IP'),
  unsignedCall('33', '서명되지 않은 호출'),
  unknown('99', '기타 에러');

  const KoreaDataApiErrorCode(this.code, this.description);

  /// Two-digit standard code returned in `resultCode` or `returnReasonCode`.
  final String code;

  /// Human-readable Korean description.
  final String description;

  /// Maps a raw `resultCode` / `returnReasonCode` string to [KoreaDataApiErrorCode].
  ///
  /// Returns [KoreaDataApiErrorCode.unknown] when the code is unrecognized.
  static KoreaDataApiErrorCode fromCode(String? rawCode) {
    final normalized = rawCode?.trim().padLeft(2, '0');
    if (normalized == null || normalized.isEmpty) {
      return KoreaDataApiErrorCode.unknown;
    }
    for (final value in values) {
      if (value.code == normalized) {
        return value;
      }
    }
    return KoreaDataApiErrorCode.unknown;
  }
}

/// Predictable, recoverable exception thrown or returned in `Left` by
/// `korea_data_core` and dependent public data API packages.
///
/// Extends [CustomCheckedException] from `error_guard` so `CheckedException`
/// boundaries and `toMap()` structured logging work seamlessly while redacting
/// sensitive values such as service keys.
final class KoreaDataException extends CustomCheckedException<Object?> {
  const KoreaDataException({
    required this.type,
    required super.value,
    this.apiErrorCode,
    this.statusCode,
    this.rawResultCode,
    this.rawResultMessage,
    super.message,
    super.cause,
  }) : super(prefix: 'KoreaData');

  /// High-level error category.
  final KoreaDataErrorType type;

  /// Parsed public data portal error code when [type] is [KoreaDataErrorType.api].
  final KoreaDataApiErrorCode? apiErrorCode;

  /// HTTP status code when [type] is [KoreaDataErrorType.http].
  final int? statusCode;

  /// Raw `resultCode` / `returnReasonCode` returned by the server.
  final String? rawResultCode;

  /// Raw `resultMsg` / `returnAuthMsg` returned by the server.
  final String? rawResultMessage;

  factory KoreaDataException.network(String detail, {Object? cause}) {
    return KoreaDataException(
      type: KoreaDataErrorType.network,
      value: '[REDACTED]',
      message: ErrorMessage(detail, locale: KoreaDataErrorType.network),
      cause: cause,
    );
  }

  factory KoreaDataException.http({
    required int statusCode,
    String? detail,
    Object? cause,
  }) {
    return KoreaDataException(
      type: KoreaDataErrorType.http,
      value: statusCode,
      statusCode: statusCode,
      message: ErrorMessage(
        detail ?? 'HTTP request failed with status $statusCode.',
        locale: KoreaDataErrorType.http,
      ),
      cause: cause,
    );
  }

  factory KoreaDataException.api({
    required String resultCode,
    required String resultMessage,
    Object? cause,
  }) {
    final code = KoreaDataApiErrorCode.fromCode(resultCode);
    return KoreaDataException(
      type: KoreaDataErrorType.api,
      value: resultCode,
      apiErrorCode: code,
      rawResultCode: resultCode,
      rawResultMessage: resultMessage,
      message: ErrorMessage(
        'Public Data Portal API error [$resultCode]: $resultMessage',
        locale: code,
      ),
      cause: cause,
    );
  }

  factory KoreaDataException.parse(String detail, {Object? cause}) {
    return KoreaDataException(
      type: KoreaDataErrorType.parse,
      value: '[PAYLOAD]',
      message: ErrorMessage(detail, locale: KoreaDataErrorType.parse),
      cause: cause,
    );
  }

  factory KoreaDataException.validation(
    String detail, {
    Object? value,
    Object? cause,
  }) {
    return KoreaDataException(
      type: KoreaDataErrorType.validation,
      value: value ?? '[REDACTED]',
      message: ErrorMessage(detail, locale: KoreaDataErrorType.validation),
      cause: cause,
    );
  }

  @override
  String createMessage({required String errorPrefix}) {
    final base = message.english.isNotEmpty
        ? message.english
        : type.description;
    return '$prefix$errorPrefix [${type.name}]: $base';
  }

  @override
  Map<String, Object?> toMap() => {
    ...super.toMap(),
    'type': type.name,
    'apiErrorCode': ?apiErrorCode?.code,
    'statusCode': ?statusCode,
    'rawResultCode': ?rawResultCode,
    'rawResultMessage': ?rawResultMessage,
  };
}
