import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('DataPortalDateTime', () {
    test('formats DateTime into compact yyyyMMdd, HHmm, yyyyMMddHHmm', () {
      final dt = DateTime(2026, 12, 25, 0, 30);

      expect(dt.toDate(), '20261225');
      expect(dt.toTime(), '0030');
      expect(dt.toDateTime(), '202612250030');
    });

    test('formats midnight as 0005 instead of 2405', () {
      final midnight = DateTime(2026, 1, 1, 0, 5);
      expect(midnight.toDate(), '20260101');
      expect(midnight.toTime(), '0005');
    });

    test('tryParse parses valid yyyyMMdd and HHmm into DateTime.new', () {
      final parsed = DataPortalDateTime.tryParse('20261224', '0500');
      expect(parsed, DateTime(2026, 12, 24, 5, 0));
      expect(parsed?.isUtc, isFalse);
    });

    test('tryParse returns null on invalid or out-of-range input', () {
      expect(DataPortalDateTime.tryParse('2026', '0500'), isNull);
      expect(DataPortalDateTime.tryParse('20261224', 'ab00'), isNull);
      expect(DataPortalDateTime.tryParse('20261301', '0500'), isNull);
      expect(DataPortalDateTime.tryParse('20260230', '0500'), isNull);
      expect(DataPortalDateTime.tryParse('20261224', '2500'), isNull);
    });
  });
}
