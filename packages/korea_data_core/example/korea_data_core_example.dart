import 'package:korea_data_core/korea_data_core.dart';

void main() {
  final seoul = KoreaLocation.fromLatLng(
    latitude: 37.5635694,
    longitude: 126.9800083,
  );
  print('Seoul grid: nx=${seoul.nx}, ny=${seoul.ny}');

  final nowKst = KstDateTime.now();
  print('Current KST: ${KstDateTime.formatDateTime(nowKst)}');
}
