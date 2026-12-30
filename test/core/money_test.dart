import 'package:equb_app/core/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses and formats minor currency units without floating point', () {
    expect(parseMoney('1000.50'), 100050);
    expect(parseMoney('1000'), 100000);
    expect(parseMoney('0.5'), 50);
    expect(formatMoney(100050), '1000.50');
  });

  test(
    'rejects malformed, negative, over-precision, and overflowing values',
    () {
      expect(parseMoney(''), isNull);
      expect(parseMoney('abc'), isNull);
      expect(parseMoney('-1.00'), isNull);
      expect(parseMoney('1.001'), isNull);
      expect(parseMoney('92233720368547759.00'), isNull);
    },
  );
}
