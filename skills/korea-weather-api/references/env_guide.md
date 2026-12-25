# Environment Key Management (`flutter_dotenv`) & `Dio` Caching

Detailed setup for loading `data.go.kr` service keys from `.env` and reducing
daily API quota usage with a custom `Dio` interceptor.

---

## 1. Loading API Keys with `flutter_dotenv`

1. Create `.env` at the project root and add `.env` to `.gitignore`:

```env
DATA_GO_KR_SERVICE_KEY=YOUR_ENCODING_OR_DECODING_KEY
```

2. Register `flutter_dotenv` and `.env` in `pubspec.yaml`:

```yaml
dependencies:
  flutter_dotenv: ^5.2.1

flutter:
  assets:
    - .env
```

3. Load `.env` at app startup and inject the key into the client:

```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  final serviceKey = dotenv.env['DATA_GO_KR_SERVICE_KEY'] ?? '';
  final client = KoreaWeatherClient(serviceKey: serviceKey);
  // ...
}
```

---

## 2. Hiding API Keys in CI/CD (GitHub Actions Secrets)

Register `DATA_GO_KR_SERVICE_KEY` under **Repository → Settings → Secrets and
variables → Actions**, then inject it only at workflow runtime so the key is
never committed to Git:

```yaml
jobs:
  build_and_test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      # Option A: Generate .env for flutter_dotenv builds
      - name: Create .env from GitHub Secrets
        env:
          DATA_GO_KR_SERVICE_KEY: ${{ secrets.DATA_GO_KR_SERVICE_KEY }}
        run: |
          printf 'DATA_GO_KR_SERVICE_KEY=%s\n' "$DATA_GO_KR_SERVICE_KEY" > .env

      # Option B: Pass directly to opt-in live smoke tests via env
      - name: Run live API smoke tests
        env:
          DATA_GO_KR_SERVICE_KEY: ${{ secrets.DATA_GO_KR_SERVICE_KEY }}
        run: dart test packages/korea_weather_api/test/live_smoke_test.dart
```

---

## 3. Client-Side Caching Interceptor (Saving Daily Quota)

```dart
import 'package:dio/dio.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

final cache = <Uri, Response<dynamic>>{};
final cachingDio = Dio()
  ..interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final cached = cache[options.uri];
        if (cached != null) return handler.resolve(cached);
        handler.next(options);
      },
      onResponse: (response, handler) {
        cache[response.requestOptions.uri] = response;
        handler.next(response);
      },
    ),
  );

final client = KoreaWeatherClient(
  serviceKey: envKey,
  client: DioDataPortalClient(dio: cachingDio, onLog: print),
);
```
