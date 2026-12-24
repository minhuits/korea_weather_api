import 'package:korea_data_core/korea_data_core.dart';
import 'package:test/test.dart';

void main() {
  group('KstDateTime', () {
    test('converts UTC DateTime to KST (UTC+9)', () {
      final utc = DateTime.utc(2026, 12, 24, 15, 30); // 00:30 KST next day
      final kst = KstDateTime.from(utc);

      expect(KstDateTime.formatDate(kst), '20261225');
      expect(KstDateTime.formatTime(kst), '0030');
      expect(KstDateTime.formatDateTime(kst), '202612250030');
    });

    test('formats midnight as 0000 instead of 2400', () {
      final kstMidnight = DateTime(2026, 1, 1, 0, 5);
      expect(KstDateTime.formatDate(kstMidnight), '20260101');
      expect(KstDateTime.formatTime(kstMidnight), '0005');
    });

    test('tryParse parses valid yyyyMMdd and HHmm', () {
      final parsed = KstDateTime.tryParse('20261224', '0500');
      expect(parsed, DateTime(2026, 12, 24, 5, 0));
      expect(parsed?.isUtc, isFalse);
    });

    test('tryParse returns null on invalid or out-of-range input', () {
      expect(KstDateTime.tryParse('2026', '0500'), isNull);
      expect(KstDateTime.tryParse('20261224', 'ab00'), isNull);
      expect(KstDateTime.tryParse('20261301', '0500'), isNull);
      expect(KstDateTime.tryParse('20260230', '0500'), isNull);
      expect(KstDateTime.tryParse('20261224', '2500'), isNull);
    });
  });
}
