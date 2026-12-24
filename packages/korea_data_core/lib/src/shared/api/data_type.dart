/// Response payload format supported by Korean Public Data Portal APIs.
enum DataType {
  json('JSON'),
  xml('XML');

  const DataType(this.queryValue);

  /// Query parameter value expected by `data.go.kr` endpoints (`JSON` or `XML`).
  final String queryValue;

  /// Parses a string (case-insensitive) into [DataType].
  static DataType fromString(String? raw, {DataType fallback = DataType.json}) {
    final normalized = raw?.trim().toUpperCase();
    return switch (normalized) {
      'XML' => DataType.xml,
      'JSON' => DataType.json,
      _ => fallback,
    };
  }
}
