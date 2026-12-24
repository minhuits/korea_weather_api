import 'package:korea_data_core/src/index.dart' show DataType;

/// Header metadata returned by Korean Public Data Portal Open APIs.
final class ResponseHeader {
  const ResponseHeader({required this.resultCode, required this.resultMsg});

  /// Status code (`"00"` indicates normal success).
  final String resultCode;

  /// Status message (e.g. `"NORMAL_SERVICE"`).
  final String resultMsg;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResponseHeader &&
          resultCode == other.resultCode &&
          resultMsg == other.resultMsg;

  @override
  int get hashCode => Object.hash(resultCode, resultMsg);

  @override
  String toString() =>
      'ResponseHeader(resultCode: $resultCode, resultMsg: $resultMsg)';
}

/// Pagination metadata returned in the `body` of data.go.kr responses.
final class PaginationInfo {
  const PaginationInfo({
    required this.pageNo,
    required this.numOfRows,
    required this.totalCount,
  });

  final int pageNo;
  final int numOfRows;
  final int totalCount;

  /// Whether additional pages exist beyond the current [pageNo].
  bool get hasMore => pageNo * numOfRows < totalCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaginationInfo &&
          pageNo == other.pageNo &&
          numOfRows == other.numOfRows &&
          totalCount == other.totalCount;

  @override
  int get hashCode => Object.hash(pageNo, numOfRows, totalCount);

  @override
  String toString() =>
      'PaginationInfo(pageNo: $pageNo, numOfRows: $numOfRows, totalCount: $totalCount)';
}

/// Generic envelope for Korean Public Data Portal Open API responses.
final class KoreaDataResponse<T> {
  const KoreaDataResponse({
    required this.header,
    required this.pagination,
    required this.dataType,
    required this.items,
  });

  final ResponseHeader header;
  final PaginationInfo pagination;
  final DataType dataType;
  final List<T> items;

  @override
  String toString() =>
      'KoreaDataResponse(header: $header, pagination: $pagination, '
      'dataType: $dataType, items: ${items.length})';
}
