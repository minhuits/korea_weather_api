import 'package:equatable/equatable.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalTask, DataType;

/// Asynchronous [DataPortalTask] resolving to a [DataPortalResponse] of [T].
typedef DataPortalResponseTask<T> = DataPortalTask<DataPortalResponse<T>>;

/// Header metadata returned by Korean Public Data Portal Open APIs.
final class ResponseHeader extends Equatable {
  const ResponseHeader({required this.resultCode, required this.resultMessage});

  /// Status code (`"00"` indicates normal success).
  final String resultCode;

  /// Status message (e.g. `"NORMAL_SERVICE"`).
  final String resultMessage;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [resultCode, resultMessage];
}

/// Pagination metadata returned in the `body` of data.go.kr responses.
final class PaginationInfo extends Equatable {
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
  bool get stringify => true;

  @override
  List<Object?> get props => [pageNo, numOfRows, totalCount];
}

/// Generic envelope for Korean Public Data Portal Open API responses.
final class DataPortalResponse<T> extends Equatable {
  const DataPortalResponse({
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
  List<Object?> get props => [header, pagination, dataType, items];

  @override
  String toString() =>
      'DataPortalResponse(header: $header, pagination: $pagination, '
      'dataType: $dataType, items: ${items.length})';
}
