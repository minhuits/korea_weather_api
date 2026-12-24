# `korea_weather_api` Reference

Use `korea_weather_api` (`^2.0.0`) for Korea Meteorological Administration (KMA)
Short-term (`VilageFcstInfoService_2.0`) and Mid-term (`MidFcstInfoService`)
Open APIs.

## 1. Service Namespaces

Create `KoreaWeatherClient` and access endpoints through `shortTerm` and `midTerm`:

### Short-term (`client.shortTerm.*`)
| Method | KMA Operation | Return Item |
| :--- | :--- | :--- |
| `findNowcastByLocation` | `getUltraSrtNcst` (초단기실황) | `UltraShortNowcastItem` |
| `findUltraForecastByLocation` | `getUltraSrtFcst` (초단기예보) | `UltraShortForecastItem` |
| `findForecastByLocation` | `getVilageFcst` (단기예보) | `ShortTermForecastItem` |
| `findVersionByFileType` | `getFcstVersion` (예보버전) | `ForecastVersionItem` |

### Mid-term (`client.midTerm.*`)
| Method | KMA Operation | Key Parameter | Return Item |
| :--- | :--- | :--- | :--- |
| `findOutlookByStation` | `getMidFcst` (중기전망) | `stationId` (default `'108'`) | `MidOutlookItem` |
| `findLandByRegion` | `getMidLandFcst` (중기육상) | `regionId` (e.g. `'11B00000'`) | `MidLandItem` |
| `findTemperatureByRegion` | `getMidTa` (중기기온) | `regionId` (e.g. `'11B10101'`) | `MidTemperatureItem` |
| `findSeaByRegion` | `getMidSeaFcst` (중기해상) | `regionId` (e.g. `'12A20000'`) | `MidSeaItem` |

## 2. Base Time Control (`WeatherBaseTime`)

- `WeatherBaseTime.auto([DateTime? dateTime])`: Automatically snaps to the latest
  valid KMA release slot (supports both current and historical dates).
- `WeatherBaseTime.exact(DateTime dateTime)`: Uses the exact timestamp without
  snapping.

```dart
final yesterday = DateTime.now().subtract(const Duration(days: 1));
final result = await client.shortTerm
    .findForecastByLocation(
      location: KoreaLocation.seoul,
      baseTime: WeatherBaseTime.auto(yesterday),
    )
    .run();
```

## 3. Domain Helpers & Projections

- **Short-term / Ultra-short grouping**:
  - `response.items.groupedByForecastTime()` → `List<ForecastGroup>` sorted chronologically.
  - `ForecastGroup` exposes typed getters: `temperature`, `minTemperature`, `maxTemperature`, `humidity`, `precipitationProbability`, `skyStatus` (`SkyStatus?`), `precipitationType` (`PrecipitationType?`), `windSpeed`, `windDirection`, `precipitationText`, `snowText`.
- **Nowcast indexing**:
  - `response.items.indexedByCategory()` → `Map<WeatherCategory, UltraShortNowcastItem>`.
- **Mid-term daily projections**:
  - `midLandItem.toDailyForecasts()` → `List<MidLandDayForecast>` (dayOffset 3..10).
  - `midTemperatureItem.toDailyForecasts()` → `List<MidTemperatureDayForecast>`.
  - `midSeaItem.toDailyForecasts()` → `List<MidSeaDayForecast>`.
- **Clean domain fields**:
  - Forecast/nowcast raw value is `item.value` (mapped from `fcstValue`/`obsrValue`).
  - Mid-term outlook text is `item.summary` (mapped from `wfSv`); region code is `item.regionId` (mapped from `regId`).
