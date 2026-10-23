import 'package:flutter_driving_tutorials/core/ads/ad_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('first-launch ad-free period', () {
    final firstLaunch = DateTime.utc(2026, 1, 1, 12);

    test('continues until 24 hours have elapsed', () {
      final now = firstLaunch.add(const Duration(hours: 23, minutes: 59));

      expect(AdService.isAdFreePeriodElapsed(firstLaunch, now), isFalse);
    });

    test('ends exactly 24 hours after first launch', () {
      final now = firstLaunch.add(const Duration(hours: 24));

      expect(AdService.isAdFreePeriodElapsed(firstLaunch, now), isTrue);
    });
  });
}
