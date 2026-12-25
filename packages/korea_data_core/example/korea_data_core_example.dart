import 'package:korea_data_core/korea_data_core.dart';

void main() {
  // Built-in Seoul location or custom WGS84 / KMA grid conversion
  final seoul = KoreaLocation.seoul;
  final busan = KoreaLocation.fromLatLng(
    latitude: 35.1796,
    longitude: 129.0756,
  );
  final approxBusan = busan.grid.toGeo();

  print('Seoul grid: nx=${seoul.nx}, ny=${seoul.ny}');
  print(
    'Busan grid: nx=${busan.nx}, ny=${busan.ny} '
    '(approx ${approxBusan.latitude.toStringAsFixed(4)}, '
    '${approxBusan.longitude.toStringAsFixed(4)})',
  );

  // Compact datetime formatting & parsing
  final now = DateTime.now();
  final date = now.toDate();
  final time = now.toTime();
  print('Compact: $date $time -> ${DataPortalDateTime.tryParse(date, time)}');

  // Safe serviceKey normalization (Encoding or Decoding key)
  final normalized = ServiceKey.normalize('SAMPLE%2BKEY%3D%3D');
  print('Normalized key length: ${normalized.length}');
}
