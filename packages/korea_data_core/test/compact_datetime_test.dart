import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('CompactDateTime', () {
    test('formats DateTime into compact yyyyMMdd, HHmm, yyyyMMddHHmm', () {
      final dt = DateTime(2026, 12, 25, 0, 30);

      expect(CompactDateTime.formatDate(dt), '20261225');
      expect(CompactDateTime.formatTime(dt), '0030');
      expect(CompactDateTime.formatDateTime(dt), '202612250030');
      expect(dt.toCompactDateTime(), '202612250030');
    });

    test('formats midnight as 0005 instead of 2405', () {
      final midnight = DateTime(2026, 1, 1, 0, 5);
      expect(midnight.toCompactDate(), '20260101');
      expect(midnight.toCompactTime(), '0005');
    });

    test('tryParse parses valid yyyyMMdd and HHmm into DateTime.new', () {
      final parsed = CompactDateTime.tryParse('20261224', '0500');
      expect(parsed, DateTime(2026, 12, 24, 5, 0));
      expect(parsed?.isUtc, isFalse);
    });

    test('tryParse returns null on invalid or out-of-range input', () {
      expect(CompactDateTime.tryParse('2026', '0500'), isNull);
      expect(CompactDateTime.tryParse('20261224', 'ab00'), isNull);
      expect(CompactDateTime.tryParse('20261301', '0500'), isNull);
      expect(CompactDateTime.tryParse('20260230', '0500'), isNull);
      expect(CompactDateTime.tryParse('20261224', '2500'), isNull);
    });
  });
}
