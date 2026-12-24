# `airkorea_api` Reference

Use `airkorea_api` (`^0.1.0`) for Korea Environment Corporation AirKorea
Air Pollution (`ArpltnInforInqireSvc`) and Monitoring Station
(`MsrstnInfoInqireSvc`) Open APIs.

## 1. Service Namespaces

Create `AirKoreaClient` and access endpoints through `airPollution` and `station`:

### Air Pollution (`client.airPollution.*`)
| Method | AirKorea Operation | Key Parameters | Return Item |
| :--- | :--- | :--- | :--- |
| `findByStation` | `getMsrstnAcctoRltmMesureDnsty` | `stationName`, `dataTerm` (`AirDataTerm`) | `AirMeasurementItem` |
| `findBySido` | `getCtprvnRltmMesureDnsty` | `sidoName` (e.g. `'서울'`, `'전국'`) | `AirMeasurementItem` |
| `findAllForecasts` | `getMinuDustFrcstDspth` | `searchDate` (`DateTime?`), `informCode` (`AirPollutantCode?`) | `AirForecastItem` |

### Monitoring Stations (`client.station.*`)
| Method | AirKorea Operation | Key Parameters | Return Item |
| :--- | :--- | :--- | :--- |
| `findAllNearby` | `getNearbyMsrstnList` | `tmX`, `tmY` | `NearbyStationItem` |
| `findAll` | `getMsrstnList` | `address?`, `stationName?` | `StationItem` |
| `findTmCoordinateByUmd` | `getTMStdrCrdnt` | `umdName` (e.g. `'역삼동'`) | `TmCoordinateItem` |

## 2. Typical Location-to-Air-Quality Flow

```dart
final client = AirKoreaClient(serviceKey: envKey);
try {
  // 1. Resolve TM coordinates by neighborhood (읍/면/동)
  final tmResult = await client.station.findTmCoordinateByUmd(umdName: '역삼동').run();

  // 2. Find nearest monitoring station using tmX / tmY
  // 3. Fetch real-time PM10 / PM2.5 measurements for that station
  final airResult = await client.airPollution
      .findByStation(stationName: '강남구', dataTerm: AirDataTerm.daily)
      .run();

  airResult.match(
    (error) => print('Failed: ${error.message}'),
    (response) {
      final latest = response.items.firstOrNull;
      print('PM10: ${latest?.pm10} (${latest?.pm10Grade?.label})');
      print('PM2.5: ${latest?.pm25} (${latest?.pm25Grade?.label})');
    },
  );
} finally {
  client.close();
}
```

## 3. AirKorea-Specific Behavior

- **Missing Values (`"-"`)**: AirKorea returns `"-"` or `""` during sensor
  maintenance. `AirMeasurementItem` and other models automatically coerce
  `"-"` / blank values to `null` (e.g. `pm10`, `pm25`, `so2`, `actionGuide`).
- **Grade Enum (`AirQualityGrade`)**: `pm10Grade`, `pm25Grade`, `khaiGrade`,
  `so2Grade`, `coGrade`, `o3Grade`, `no2Grade` parse codes `1`–`4` into
  `good` (`좋음`), `moderate` (`보통`), `bad` (`나쁨`), `veryBad` (`매우나쁨`).
- **Regional Forecast Map**: `AirForecastItem.regionalGrades` parses
  `"서울 : 보통,제주 : 좋음"` into an unmodifiable `Map<String, String>`.
- **Query Format**: Uses lowercase `returnType=json|xml` and `yyyy-MM-dd` for
  `searchDate` automatically.
