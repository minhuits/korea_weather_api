/// File type parameter (`ftype`) for KMA 예보버전조회 (`getFcstVersion`).
enum ForecastFileType {
  /// 동네예보실황 (초단기실황).
  odam('ODAM'),

  /// 동네예보초단기 (초단기예보).
  vsrt('VSRT'),

  /// 동네예보단기 (단기예보).
  shrt('SHRT');

  const ForecastFileType(this.queryValue);

  /// Query parameter value (`ODAM`, `VSRT`, `SHRT`).
  final String queryValue;
}
