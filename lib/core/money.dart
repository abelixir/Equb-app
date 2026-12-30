final _moneyPattern = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$');
final _maxSqliteInteger = BigInt.parse('9223372036854775807');

int? parseMoney(String input) {
  final match = _moneyPattern.firstMatch(input.trim());
  if (match == null) return null;

  final whole = BigInt.tryParse(match.group(1)!);
  if (whole == null) return null;

  final fractional = int.parse((match.group(2) ?? '').padRight(2, '0'));
  final minor = whole * BigInt.from(100) + BigInt.from(fractional);
  if (minor > _maxSqliteInteger) return null;
  return minor.toInt();
}

String formatMoney(int amountMinor) {
  if (amountMinor < 0) {
    throw ArgumentError.value(
      amountMinor,
      'amountMinor',
      'Must not be negative.',
    );
  }
  final major = amountMinor ~/ 100;
  final minor = (amountMinor % 100).toString().padLeft(2, '0');
  return '$major.$minor';
}
