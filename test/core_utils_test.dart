import 'package:flutter_test/flutter_test.dart';

import 'package:vanglish/core/utils/app_validators.dart';
import 'package:vanglish/core/utils/date_formatter.dart';

void main() {
  group('AppValidators', () {
    test('email', () {
      final validate = AppValidators.email();
      expect(validate(''), isNotNull);
      expect(validate('not-an-email'), isNotNull);
      expect(validate('hello@example.com'), isNull);
    });

    test('password needs 8 characters', () {
      final validate = AppValidators.password();
      expect(validate('short'), isNotNull);
      expect(validate('longenough'), isNull);
    });

    test('phone', () {
      final validate = AppValidators.phone();
      expect(validate('123'), isNotNull);
      expect(validate('+8801712345678'), isNull);
    });
  });

  group('DateFormatter', () {
    final now = DateTime(2026, 12, 8, 12);

    test('relative', () {
      expect(DateFormatter.relative(now, now: now), 'Just now');
      expect(DateFormatter.relative(now.subtract(const Duration(minutes: 5)), now: now), '5m ago');
      expect(DateFormatter.relative(now.subtract(const Duration(days: 1)), now: now), 'Yesterday');
    });

    test('duration', () {
      expect(DateFormatter.duration(const Duration(minutes: 5, seconds: 7)), '05:07');
      expect(DateFormatter.duration(const Duration(hours: 1, minutes: 2, seconds: 3)), '1:02:03');
    });
  });
}
