import 'package:intl/intl.dart';

/// Number display helpers.
abstract final class NumberFormatter {
  static final NumberFormat _compact = NumberFormat.compact();
  static final NumberFormat _decimal = NumberFormat.decimalPattern();

  /// 1234 → 1.2K, 2500000 → 2.5M
  static String compact(num value) => _compact.format(value);

  /// 1234567 → 1,234,567
  static String decimal(num value) => _decimal.format(value);

  /// 9.99 → $9.99
  static String currency(num value, {String symbol = r'$', int decimalDigits = 2}) =>
      NumberFormat.currency(symbol: symbol, decimalDigits: decimalDigits).format(value);
}
