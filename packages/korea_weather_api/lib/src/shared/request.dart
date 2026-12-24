import 'package:korea_data_core/korea_data_core.dart' show DataType;

/// Base query parameters shared across KMA forecast Open APIs.
class KmaBaseRequest {
  const KmaBaseRequest({
    required this.serviceKey,
    required this.pageNo,
    required this.numOfRows,
    required this.dataType,
    required this.baseDateTime,
  });

  final String serviceKey;
  final int pageNo;
  final int numOfRows;
  final DataType dataType;

  /// Resolved timestamp formatted to `base_date`/`base_time`, `basedatetime`,
  /// or `tmFc` at the query boundary.
  final DateTime baseDateTime;
}
